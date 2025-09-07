// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: PendingOrdersScreen(),
//     );
//   }
// }
//
// class PendingOrdersScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start, // Aligns content to the left
//         children: [
//           // Page Title with Yellow Background
//           Container(
//             width: double.infinity,
//             color: Colors.amber,
//             padding: EdgeInsets.all(16.0),
//             child: Text(
//               'PENDING ORDERS',
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black,
//               ),
//             ),
//           ),
//
//           // Table Header
//           Container(
//             width: double.infinity,
//             color: Colors.amber,
//             child: Column(
//               children: [
//                 Container(
//                   color: Colors.brown,
//                   padding: EdgeInsets.all(8.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _buildHeaderCell('SR NO'),
//                       _buildHeaderCell('DISH NAME'),
//                       _buildHeaderCell('QUANTITY'),
//                       _buildHeaderCell('TABLE NO'),
//                       _buildHeaderCell('TIME'),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Orders List
//           Expanded(
//             child: Container(
//               color: Colors.white,
//               child: ListView(
//                 children: [
//                   _buildOrderRow('1', 'CHICKEN PIZZA', 'x3', '2', '7:45 PM'),
//                 ],
//               ),
//             ),
//           ),
//
//           // Completed Orders Button (Centered, Not Full Width)
//           Padding(
//             padding: EdgeInsets.all(10.0),
//             child: Center(
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.amber, // Yellow background
//                   padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8), // Rounded corners
//                   ),
//                 ),
//                 onPressed: () {
//                   // Button action
//                 },
//                 child: Text(
//                   'COMPLETED ORDERS',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildHeaderCell(String text) {
//     return Expanded(
//       child: Container(
//         padding: EdgeInsets.all(8.0),
//         child: Center(
//           child: Text(
//             text,
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildOrderRow(String srNo, String dish, String qty, String tableNo, String time) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 4.0), // Adds spacing between rows
//       child: Row(
//         children: [
//           _buildDataCell(srNo),
//
//           // Dish Name Column (Gray Background)
//           Expanded(
//             child: Container(
//               padding: EdgeInsets.all(12.0),
//               color: Colors.grey.shade300, // Light gray background
//               child: Center(
//                 child: Text(
//                   dish,
//                   style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
//                 ),
//               ),
//             ),
//           ),
//
//           _buildDataCell(qty),
//
//           // Table No Column (Gray Background)
//           Expanded(
//             child: Container(
//               padding: EdgeInsets.all(12.0),
//               color: Colors.grey.shade300, // Light gray background
//               child: Center(
//                 child: Text(
//                   tableNo,
//                   style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
//                 ),
//               ),
//             ),
//           ),
//
//           _buildDataCell(time),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDataCell(String text) {
//     return Expanded(
//       child: Container(
//         padding: EdgeInsets.all(12.0),
//         child: Center(
//           child: Text(
//             text,
//             style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
//           ),
//         ),
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'completedOrder.dart';
//
// class PendingOrdersScreen extends StatefulWidget {
//   @override
//   _PendingOrdersScreenState createState() => _PendingOrdersScreenState();
// }
//
// class _PendingOrdersScreenState extends State<PendingOrdersScreen> {
//   List<Map<String, dynamic>> flatOrders = [];
//   Set<String> inProgressOrders = {}; // Track which orders are in progress
//
//   @override
//   void initState() {
//     super.initState();
//     fetchOrders();
//   }
//
//   Future<void> fetchOrders() async {
//     final response = await http.get(Uri.parse(
//         "http://192.168.100.165:8000/api/table/order/status/pending"));
//     if (response.statusCode == 200) {
//       final decoded = json.decode(response.body);
//       List<dynamic> rawOrders = decoded['data'];
//
//       List<Map<String, dynamic>> flattened = [];
//
//       for (var order in rawOrders) {
//         for (var item in order['items']) {
//           if (item['status'] == 'pending') {
//             flattened.add({
//               'orderId': order['_id'],
//               'itemId': item['_id'],
//               'sr_no': flattened.length + 1,
//               'dish_name': item['name'] ?? 'Unnamed Dish',
//               'quantity': item['quantity'] ?? 0,
//               'table_no': order['tableId']?.toString() ?? '-'
//             });
//           }
//         }
//       }
//
//       setState(() {
//         flatOrders = flattened;
//       });
//     } else {
//       throw Exception("Failed to load orders");
//     }
//   }
//
//   Future<void> markStarted(String orderId) async {
//     final response = await http.post(
//       Uri.parse(
//           "http://192.168.100.165:8000/api/table/order/mark-in-progress/$orderId"),
//     );
//
//     if (response.statusCode == 200) {
//       setState(() {
//         inProgressOrders.add(orderId);
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Marked as in-progress")),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Failed to update status")),
//       );
//     }
//   }
//
//   void moveToCompletedOrders(int index) {
//     final order = flatOrders[index];
//
//     // Optionally, you can also add timestamp here if needed
//
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => CompletedOrdersScreen(order: order),
//       ),
//     );
//
//     // Optionally remove the order from pending list
//     setState(() {
//       flatOrders.removeAt(index);
//       checkboxStates.removeAt(index);
//     });
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           Container(
//             width: double.infinity,
//             color: Colors.amber,
//             padding: EdgeInsets.all(16.0),
//             child: Text(
//               "PENDING ORDERS",
//               style: TextStyle(fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black),
//             ),
//           ),
//           Container(
//             color: Colors.brown,
//             padding: EdgeInsets.symmetric(vertical: 12.0),
//             child: Row(
//               children: [
//                 _buildHeaderCell('SR NO'),
//                 _buildHeaderCell('DISH NAME'),
//                 _buildHeaderCell('QUANTITY'),
//                 _buildHeaderCell('TABLE NO'),
//                 _buildHeaderCell('STARTED'),
//                 _buildHeaderCell('ORDER COMPLETE'),
//               ],
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               itemCount: flatOrders.length,
//               itemBuilder: (context, index) {
//                 final order = flatOrders[index];
//                 return _buildOrderRow(index, order);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildHeaderCell(String text) {
//     return Expanded(
//       flex: 1,
//       child: Center(
//         child: Text(
//           text,
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildOrderRow(int index, dynamic order) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 2.0),
//       padding: EdgeInsets.symmetric(vertical: 10.0),
//       decoration: BoxDecoration(
//         border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
//       ),
//       child: Row(
//         children: [
//           _buildDataCell(order['sr_no'].toString()),
//           _buildDataCell(order['dish_name'], isHighlighted: true),
//           _buildDataCell('x${order['quantity']}'),
//           _buildDataCell(order['table_no'].toString(), isHighlighted: true),
//           _buildStartedButton(order['orderId']),
//           _buildCompleteButton(index),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDataCell(String text, {bool isHighlighted = false}) {
//     return Expanded(
//       flex: 1,
//       child: Container(
//         padding: EdgeInsets.all(8.0),
//         color: isHighlighted ? Colors.grey.shade300 : Colors.transparent,
//         child: Center(
//           child: Text(
//             text,
//             style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStartedButton(String orderId) {
//     final isInProgress = inProgressOrders.contains(orderId);
//
//     return Expanded(
//       flex: 1,
//       child: Center(
//         child: ElevatedButton(
//           onPressed: isInProgress ? null : () => markStarted(orderId),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: isInProgress ? Colors.grey : Colors.blue,
//           ),
//           child: Text(
//             isInProgress ? "In Progress" : "Started",
//             style: TextStyle(color: Colors.black),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCompleteButton(int index) {
//     return Expanded(
//       flex: 1,
//       child: Center(
//         child: ElevatedButton(
//           onPressed: () => moveToCompletedOrders(index),
//           style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//           child: Text("Complete", style: TextStyle(color: Colors.white)),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'completedOrder.dart';
import 'package:intl/intl.dart';

class PendingOrdersScreen extends StatefulWidget {
  @override
  _PendingOrdersScreenState createState() => _PendingOrdersScreenState();
}

class _PendingOrdersScreenState extends State<PendingOrdersScreen> {
  List<Map<String, dynamic>> flatOrders = [];
  List<Map<String, dynamic>> completedOrders = []; // Track completed orders

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    final response = await http.get(Uri.parse("https://cafe-backend-45vn.onrender.com/api/table/order/status/pending"));
    print(response.body);
    print(response.statusCode);
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      List<dynamic> rawOrders = decoded['data'];

      List<Map<String, dynamic>> flattened = [];

      print(rawOrders);

      for (var order in rawOrders) {
        for (var item in order['items']) {
          if (item['status'] == 'pending') {
            flattened.add({
              'orderId': order['_id'],
              'itemId': item['_id'],
              'started': false,
              'sr_no': flattened.length + 1,
              'dish_name': item['name'] ?? 'Unnamed Dish',
              'quantity': item['quantity'] ?? 0,
              'table_no': order['tableId']?.toString() ?? '-'
            });
          }
        }
      }

      setState(() {
        flatOrders = flattened;

      });
      print(flattened);
    } else {
      throw Exception("Failed to load orders");
    }
  }

  Future<void> markAsStarted(int index) async {
    final order = flatOrders[index];

    print(order);

    final dynamic id = order['orderId'];
    if (id == null) {
      return;
    }
    final String orderId = id;

    final url = Uri.parse("https://cafe-backend-45vn.onrender.com/api/table/order/mark-in-progress/$orderId");

    final response = await http.post(url);
    if (response.statusCode == 200) {
      setState(() {
        flatOrders[index]['started'] = true;
      });
    } else {
      print("Failed to mark as started");
    }


    final url2 = Uri.parse("https://cafe-backend-45vn.onrender.com/api/table/order/mark-item");
    final String itemId = order['itemId'];
    final response2 = await http.post(
      url2,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'orderId': orderId,
        'itemId': itemId,
        'mark': 'in-progress',
      }),
    );
  }

  Future<void> moveToCompletedOrders(int index) async {
    final order = flatOrders[index];

    // Add the completed time
    final String completedTime = DateFormat('yyyy-MM-dd - kk:mm:ss').format(DateTime.now());
    order['completedTime'] = completedTime;

    setState(() {
      completedOrders.add(order); // Add to the list of completed orders
      flatOrders.removeAt(index); // Remove the order from pending orders
    });


    final url2 = Uri.parse("https://cafe-backend-45vn.onrender.com/api/table/order/mark-item");
    final String itemId = order['itemId'];
    final String orderId = order['orderId'];
    final response2 = await http.post(
      url2,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'orderId': orderId,
        'itemId': itemId,
        'mark': 'completed',
      }),
    );
  }

  void goToCompletedOrders(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CompletedOrdersScreen(
          completedOrders: completedOrders, // Pass the list of completed orders
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.amber,
            padding: EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "PENDING ORDERS",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                ElevatedButton(
                  onPressed: () => goToCompletedOrders(context),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: Text("Completed Orders", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
          Container(
            color: Colors.brown,
            padding: EdgeInsets.symmetric(vertical: 12.0),
            child: Row(
              children: [
                _buildHeaderCell('SR NO'),
                _buildHeaderCell('DISH NAME'),
                _buildHeaderCell('QUANTITY'),
                _buildHeaderCell('TABLE NO'),
                _buildHeaderCell('STARTED'),
                _buildHeaderCell('COMPLETE'),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: flatOrders.length,
              itemBuilder: (context, index) {
                final order = flatOrders[index];
                return _buildOrderRow(index, order);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String text) {
    return Expanded(
      flex: 1,
      child: Center(
        child: Text(text, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildOrderRow(int index, dynamic order) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 2.0),
      padding: EdgeInsets.symmetric(vertical: 10.0),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          _buildDataCell(order['sr_no'].toString()),
          _buildDataCell(order['dish_name'], isHighlighted: true),
          _buildDataCell('x${order['quantity']}'),
          _buildDataCell(order['table_no'].toString(), isHighlighted: true),
          _buildStartButton(index),
          _buildCompleteButton(index),
        ],
      ),
    );
  }

  Widget _buildDataCell(String text, {bool isHighlighted = false}) {
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.all(8.0),
        color: isHighlighted ? Colors.grey.shade300 : Colors.transparent,
        child: Center(
          child: Text(
            text,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
      ),
    );
  }

  Widget _buildStartButton(int index) {
    final started = flatOrders[index]['started'] == true;

    return Expanded(
      flex: 1,
      child: Center(
        child: ElevatedButton(
          onPressed: started ? null : () => markAsStarted(index),
          style: ElevatedButton.styleFrom(
            backgroundColor: started ? Colors.grey : Colors.blue,
          ),
          child: Text(
            started ? "In Progress" : "Start",
            style: TextStyle(color: Colors.black),
          ),
        ),
      ),
    );
  }

  Widget _buildCompleteButton(int index) {
    return Expanded(
      flex: 1,
      child: Center(
        child: ElevatedButton(
          onPressed: () => moveToCompletedOrders(index),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          child: Text("Complete", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}






