import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutterproject/cart_controller.dart';
import 'package:flutterproject/cart_page.dart';
import 'package:flutterproject/shoe_detail.dart';
import 'package:get/get.dart';

class Shoes extends StatefulWidget {
  final String username;
   Shoes({super.key, required this.username});


  @override
  State<Shoes> createState() => _ShoesState();
}

class _ShoesState extends State<Shoes> {
  String searchQuery = "";
  final CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Welcome back, ${widget.username}"),
      //   leading: Image(
      //     image: AssetImage("assets/images/logo.png"),
      //     width: 120,
      //     height: 120,
      //   ),
      //   actions: [
      //     IconButton(onPressed: (){

      //     },
      //      icon: Icon(Icons.shopping_cart)
      //      )
      //   ],
      // ),
      appBar: AppBar(
        title: Text("Welcome back, ${widget.username}"),
        leading: Image(
          image: AssetImage("assets/images/logo.png"),
          width: 120,
          height: 120,
        ),
        actions: [
          Obx(() => Stack(
                alignment: Alignment.topRight,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart_outlined, size: 30,color: Color(0xFF339CC8),),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => CartPage()),
                      );
                    },
                  ),
                  if (cartController.cartCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: Color(0xFF1A73A4),
                        child: Text(
                          cartController.cartCount.toString(),
                          style:
                              const TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ),
                ],
              )),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              "What are you looking for?",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 10),
            // Search bar
            TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Search shoes...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('shoes').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(child: Text("No data found"));
                  }

                  // Filter shoes based on search query
                  final filteredShoes = snapshot.data!.docs.where((doc) {
                    final name = doc['name'].toString().toLowerCase();
                    return name.contains(searchQuery.toLowerCase());
                  }).toList();

                  if (filteredShoes.isEmpty) {
                    return Center(child: Text("No shoes match your search"));
                  }

                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 7 / 11,
                    ),
                    itemCount: filteredShoes.length,
                    itemBuilder: (context, i) {
                      final shoe = filteredShoes[i];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              spreadRadius: 2,
                              blurRadius: 8,
                              offset: Offset(3, 3),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Image.network(
                                shoe['image'],
                                width: 220,
                                height: 180,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(height: 5),
                              Text(
                                shoe['name'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 21,
                                ),
                              ),
                              Text(
                                '\$${shoe['price']}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 19,
                                  color: Colors.red,
                                ),
                              ),
                              SizedBox(height: 5),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ShoeDetail(
                                        name: shoe['name'],
                                        image: shoe['image'],
                                        price: shoe['price'],
                                        description: shoe['description'],
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: double.infinity,
                                  height: 35,
                                  decoration: BoxDecoration(
                                    color: Color(0xFF1A73A4),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'View More',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
