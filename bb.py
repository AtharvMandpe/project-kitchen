# from pymongo import MongoClient
# from concurrent.futures import ThreadPoolExecutor
# import pandas as pd
# import time
# import sys

# class MongoFetcher:
#     def __init__(self):
#         self.client = MongoClient("mongodb://localhost:27017")  # Local Mongo
#         self.db = self.client["test_db"]

#     def get_data_sequential(self, collection_name: str, query=None, projection=None, limit=None):
#         if query is None:
#             query = {}

#         collection = self.db[collection_name]

#         start_time = time.time()
#         cursor = collection.find(query, projection)
#         if limit:
#             cursor = cursor.limit(limit)

#         data = list(cursor)
#         df = pd.DataFrame(data)
#         end_time = time.time()

#         print(f"⏱️ Sequential Fetch Time: {end_time - start_time:.2f} seconds")
#         print(f"✅ DataFrame Shape: {df.shape}")
#         print(f"📦 Approx Memory: {df.memory_usage(deep=True).sum() / (1024 ** 2):.2f} MB")
#         return df

#     def get_data_parallel(self, collection_name: str, query=None, projection=None, limit=None):
#         if query is None:
#             query = {}

#         collection = self.db[collection_name]

#         if limit:
#             cursor = collection.find(query, projection).limit(limit)
#             data = list(cursor)
#             df = pd.DataFrame(data)
#             print(f"✅ [Limit] DataFrame Shape: {df.shape}")
#             return df

#         total_docs = collection.count_documents(query)
#         chunk_size = 10000
#         max_workers = 8
#         skip_values = list(range(0, total_docs, chunk_size))

#         def fetch_chunk(skip):
#             return list(collection.find(query, projection).skip(skip).limit(chunk_size))

#         start_time = time.time()
#         with ThreadPoolExecutor(max_workers=max_workers) as executor:
#             chunks = executor.map(fetch_chunk, skip_values)

#         all_data = [doc for chunk in chunks for doc in chunk]
#         df = pd.DataFrame(all_data)
#         end_time = time.time()

#         print(f"⏱️ Parallel Fetch Time: {end_time - start_time:.2f} seconds")
#         print(f"✅ DataFrame Shape: {df.shape}")
#         print(f"📦 Approx Memory: {df.memory_usage(deep=True).sum() / (1024 ** 2):.2f} MB")
#         return df

# # === Usage ===
# fetcher = MongoFetcher()

# print("\n--- SEQUENTIAL ---")
# df_seq = fetcher.get_data_sequential("test_collection")

# print("\n--- PARALLEL ---")
# df_par = fetcher.get_data_parallel("test_collection")




#####ID wala approach (skip nahi use kela)
from pymongo import MongoClient
from bson.objectid import ObjectId
from concurrent.futures import ThreadPoolExecutor, as_completed
import pandas as pd
import time


class MongoRangeFetcher:
    def __init__(self):
        self.client = MongoClient("mongodb://localhost:27017")
        self.db = self.client["test_db"]

    def get_objectid_bounds(self, collection, query):
        """Fetch minimum and maximum _id values in the collection."""
        try:
            min_id = next(collection.find(query).sort("_id", 1).limit(1))["_id"]
        except StopIteration:
            min_id = None

        try:
            max_id = next(collection.find(query).sort("_id", -1).limit(1))["_id"]
        except StopIteration:
            max_id = None

        return min_id, max_id


    def get_ranges(self, min_id, max_id, n_chunks):
        """Split _id range into n_chunks based on hexadecimal comparisons."""
        min_int = int(str(min_id), 16)
        max_int = int(str(max_id), 16)

        step = (max_int - min_int) // n_chunks
        ranges = []

        for i in range(n_chunks):
            start = min_int + i * step
            end = min_int + (i + 1) * step if i != n_chunks - 1 else max_int + 1
            ranges.append((ObjectId(hex(start)[2:].rjust(24, '0')), ObjectId(hex(end)[2:].rjust(24, '0'))))

        return ranges

    def get_data_parallel_range(self, collection_name: str, query: dict = None, projection: dict = None, n_chunks=8) -> pd.DataFrame:
        if query is None:
            query = {}

        collection = self.db[collection_name]

        # Step 1: Get min and max _id
        min_id, max_id = self.get_objectid_bounds(collection, query)
        if not min_id or not max_id:
            print("❌ Collection is empty or query returned nothing.")
            return pd.DataFrame()

        # Step 2: Generate ranges
        ranges = self.get_ranges(min_id, max_id, n_chunks)

        def fetch_range(range_pair):
            low, high = range_pair
            range_query = query.copy()
            range_query["_id"] = {"$gte": low, "$lt": high}
            return list(collection.find(range_query, projection))

        # Step 3: Fetch in parallel
        all_data = []
        start_time = time.time()

        with ThreadPoolExecutor(max_workers=n_chunks) as executor:
            futures = [executor.submit(fetch_range, r) for r in ranges]
            for future in as_completed(futures):
                all_data.extend(future.result())

        end_time = time.time()

        df = pd.DataFrame(all_data)
        print(f"⏱️ Parallel Range Fetch Time: {end_time - start_time:.2f} seconds")
        print(f"✅ DataFrame Shape: {df.shape}")
        print(f"📦 Approx Memory: {df.memory_usage(deep=True).sum() / (1024 ** 2):.2f} MB")
        return df


    def get_data_sequential_range(self, collection_name: str, query: dict = None, projection: dict = None, n_chunks=8) -> pd.DataFrame:
        if query is None:
            query = {}

        collection = self.db[collection_name]

        # Step 1: Get min and max _id
        min_id, max_id = self.get_objectid_bounds(collection, query)
        if not min_id or not max_id:
            print("❌ Collection is empty or query returned nothing.")
            return pd.DataFrame()

        # Step 2: Generate ranges
        ranges = self.get_ranges(min_id, max_id, n_chunks)

        all_data = []
        start_time = time.time()

        # Step 3: Fetch ranges one by one (sequentially)
        for r in ranges:
            low, high = r
            range_query = query.copy()
            range_query["_id"] = {"$gte": low, "$lt": high}
            docs = list(collection.find(range_query, projection))
            all_data.extend(docs)

        end_time = time.time()

        df = pd.DataFrame(all_data)
        print(f"⏱️ Sequential Range Fetch Time: {end_time - start_time:.2f} seconds")
        print(f"✅ DataFrame Shape: {df.shape}")
        print(f"📦 Approx Memory: {df.memory_usage(deep=True).sum() / (1024 ** 2):.2f} MB")
        return df



# === Example usage ===
fetcher = MongoRangeFetcher()
# df = fetcher.get_data_parallel_range("test_collection")


print("\n--- SEQUENTIAL RANGE FETCH ---")
df_seq = fetcher.get_data_sequential_range("test_collection")

print("\n--- PARALLEL RANGE FETCH ---")
df_par = fetcher.get_data_parallel_range("test_collection")