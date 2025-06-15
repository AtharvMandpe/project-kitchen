// // import 'package:flutter/material.dart';
// //
// // void main() {
// //   runApp(MyApp());
// // }
// //
// // class MyApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: CompletedOrdersScreen(),
// //     );
// //   }
// // }
// //
// // class CompletedOrdersScreen extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start, // Aligns content to the left
// //         children: [
// //           // Page Title with Yellow Background
// //           Container(
// //             width: double.infinity,
// //             color: Colors.amber,
// //             padding: EdgeInsets.all(16.0),
// //             child: Text(
// //               'PENDING ORDERS',
// //               style: TextStyle(
// //                 fontSize: 20,
// //                 fontWeight: FontWeight.bold,
// //                 color: Colors.black,
// //               ),
// //             ),
// //           ),
// //
// //           // Table Header
// //           Container(
// //             width: double.infinity,
// //             color: Colors.amber,
// //             child: Column(
// //               children: [
// //                 Container(
// //                   color: Colors.brown,
// //                   padding: EdgeInsets.all(8.0),
// //                   child: Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceAround,
// //                     children: [
// //                       _buildHeaderCell('SR NO'),
// //                       _buildHeaderCell('DISH NAME'),
// //                       _buildHeaderCell('QUANTITY'),
// //                       _buildHeaderCell('TABLE NO'),
// //                       _buildHeaderCell('TIME'),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //
// //           // Orders List
// //           Expanded(
// //             child: Container(
// //               color: Colors.white,
// //               child: ListView(
// //                 children: [
// //                   _buildOrderRow('1', 'CHICKEN PIZZA', 'x3', '2', '7:45 PM'),
// //                 ],
// //               ),
// //             ),
// //           ),
// //
// //           // Completed Orders Button (Centered, Not Full Width)
// //           Padding(
// //             padding: EdgeInsets.all(10.0),
// //             child: Center(
// //               child: ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.amber, // Yellow background
// //                   padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(8), // Rounded corners
// //                   ),
// //                 ),
// //                 onPressed: () {
// //                   // Button action
// //                 },
// //                 child: Text(
// //                   'PENDING ORDERS',
// //                   style: TextStyle(
// //                     fontSize: 16,
// //                     fontWeight: FontWeight.bold,
// //                     color: Colors.black,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _buildHeaderCell(String text) {
// //     return Expanded(
// //       child: Container(
// //         padding: EdgeInsets.all(8.0),
// //         child: Center(
// //           child: Text(
// //             text,
// //             style: TextStyle(
// //               color: Colors.white,
// //               fontWeight: FontWeight.bold,
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildOrderRow(String srNo, String dish, String qty, String tableNo, String time) {
// //     return Container(
// //       margin: EdgeInsets.symmetric(vertical: 4.0), // Adds spacing between rows
// //       child: Row(
// //         children: [
// //           _buildDataCell(srNo),
// //
// //           // Dish Name Column (Gray Background)
// //           Expanded(
// //             child: Container(
// //               padding: EdgeInsets.all(12.0),
// //               color: Colors.grey.shade300, // Light gray background
// //               child: Center(
// //                 child: Text(
// //                   dish,
// //                   style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
// //                 ),
// //               ),
// //             ),
// //           ),
// //
// //           _buildDataCell(qty),
// //
// //           // Table No Column (Gray Background)
// //           Expanded(
// //             child: Container(
// //               padding: EdgeInsets.all(12.0),
// //               color: Colors.grey.shade300, // Light gray background
// //               child: Center(
// //                 child: Text(
// //                   tableNo,
// //                   style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
// //                 ),
// //               ),
// //             ),
// //           ),
// //
// //           _buildDataCell(time),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _buildDataCell(String text) {
// //     return Expanded(
// //       child: Container(
// //         padding: EdgeInsets.all(12.0),
// //         child: Center(
// //           child: Text(
// //             text,
// //             style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'pendingOrder.dart';
//
// class CompletedOrdersScreen extends StatefulWidget {
//   @override
//   _CompletedOrdersScreenState createState() => _CompletedOrdersScreenState();
// }
//
// class _CompletedOrdersScreenState extends State<CompletedOrdersScreen> {
//   List<dynamic> orders = [];
//
//   @override
//   void initState() {
//     super.initState();
//     fetchOrders();
//   }
//
//   Future<void> fetchOrders() async {
//     final response = await http.get(Uri.parse("http://192.168.39.166:5008/completedOrders"));
//     if (response.statusCode == 200) {
//       setState(() {
//         orders = json.decode(response.body);
//       });
//     } else {
//       throw Exception("Failed to load orders");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           // Header Bar
//           Container(
//             width: double.infinity,
//             color: Colors.amber,
//             padding: EdgeInsets.all(16.0),
//             child: Text(
//               "COMPLETED ORDERS",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
//             ),
//           ),
//
//           // Table Header Row
//           Container(
//             color: Colors.brown,
//             padding: EdgeInsets.symmetric(vertical: 12.0),
//             child: Row(
//               children: [
//                 _buildHeaderCell('SR NO'),
//                 _buildHeaderCell('DISH NAME'),
//                 _buildHeaderCell('QUANTITY'),
//                 _buildHeaderCell('TABLE NO'),
//                 _buildHeaderCell('TIME'),
//               ],
//             ),
//           ),
//
//           // Orders List
//           Expanded(
//             child: ListView.builder(
//               itemCount: orders.length,
//               itemBuilder: (context, index) {
//                 final order = orders[index];
//                 return _buildOrderRow(order);
//               },
//             ),
//           ),
//
//           // Pending Orders Button
//           Container(
//             width: double.infinity,
//             color: Colors.amber,
//             padding: EdgeInsets.all(12.0),
//             child: Center(
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
//                 onPressed: () {
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => PendingOrdersScreen()));
//                 },
//                 child: Text('PENDING ORDERS', style: TextStyle(color: Colors.black)),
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
//       flex: 1,
//       child: Center(
//         child: Text(text, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//       ),
//     );
//   }
//
//   Widget _buildOrderRow(dynamic order) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 2.0),
//       padding: EdgeInsets.symmetric(vertical: 10.0),
//       decoration: BoxDecoration(
//         border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
//       ),
//       child: Row(
//         children: [
//           _buildDataCell(order['sr_no'].toString(), isHighlighted: false),
//           _buildDataCell(order['dish_name'], isHighlighted: true),
//           _buildDataCell('x${order['quantity']}', isHighlighted: false),
//           _buildDataCell(order['table_no'].toString(), isHighlighted: true),
//           _buildDataCell(order['completed_time'], isHighlighted: false),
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
//         color: isHighlighted ? Colors.grey.shade300 : Colors.transparent, // Light Grey for Alternating Columns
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
//

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CompletedOrdersScreen extends StatelessWidget {
  final List<Map<String, dynamic>> completedOrders;

  CompletedOrdersScreen({required this.completedOrders});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Yellow Bar with the "Go to Pending Orders" button
          Container(
            width: double.infinity,
            color: Colors.amber,
            padding: EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,  // Space the elements
              children: [
                Text(
                  "COMPLETED ORDERS",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                ElevatedButton(
                  onPressed: () => goToPendingOrders(context),  // Pass context here
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,  // Set background color for the button
                  ),
                  child: Text(
                    "Pending Orders",  // Button text
                    style: TextStyle(color: Colors.white),
                  ),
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
                _buildHeaderCell('COMPLETED TIME'),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: completedOrders.length,
              itemBuilder: (context, index) {
                final order = completedOrders[index];
                return _buildOrderRow(index, order);
              },
            ),
          ),
        ],
      ),
    );
  }

  // Pass context when navigating
  void goToPendingOrders(BuildContext context) {
    Navigator.pop(context); // Navigate back to the PendingOrdersScreen
  }

  Widget _buildHeaderCell(String text) {
    return Expanded(
      flex: 1,
      child: Center(
        child: Text(text, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildOrderRow(int index, Map<String, dynamic> order) {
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
          _buildDataCell(order['completedTime'].toString(), isHighlighted: true),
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
}


