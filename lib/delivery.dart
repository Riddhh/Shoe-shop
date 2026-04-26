import 'package:flutter/material.dart';

class Delivery extends StatelessWidget {
  const Delivery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar() ,
      body: Center(
        child: Column(
          children: [
            Image.asset("assets/images/deliver.gif"),
            Text("Order have been placed",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22
            ),)
          ],
        ),
      ),
    );
  }
}