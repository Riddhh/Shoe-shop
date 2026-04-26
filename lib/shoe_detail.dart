

import 'package:flutter/material.dart';
import 'package:flutterproject/cart_controller.dart';
import 'package:flutterproject/delivery.dart';
import 'package:flutterproject/favorite_cont.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class ShoeDetail extends StatelessWidget {
  ShoeDetail({super.key,required this.name,
    required this.image,
    required this.price,required this.description});
  final String name;
  final dynamic price;
  final String image;
  final String description;
    final FavoriteController favoriteController = Get.put(FavoriteController());
    final CartController cartController = Get.put(CartController());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Image(image: NetworkImage(image),width: 350,height: 350,fit: BoxFit.contain,),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(name,style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                   
                  ),),
                   Obx(() => IconButton(
                      onPressed: () {
                        favoriteController.toggleFavorite();
                      },
                      icon: Icon(
                        favoriteController.isFavorite.value
                            ? Icons.favorite
                            : Icons.favorite_outline,
                        color: favoriteController.isFavorite.value
                            ? Colors.red
                            : Colors.black,
                        size: 28,
                      ),
                    )),
              ],
            ),
             SizedBox(height: 20,),
             Text(description ,style: TextStyle(
                    fontSize: 16,
                    letterSpacing: 0.4
                  
                  ),),
              SizedBox(height: 20,),
               Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total",style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                   
                  ),),
                Text('\$${price.toString()}',style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.red
                   
                  ),)
              ],
            ),
            SizedBox(height: 20,),
            Divider(),
            SizedBox(height: 15,),
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context){
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      
                     ),
                     title: Text("Confirm Purchase"),
                     content: Text("Add to cart?"),
                     actions: [
        
            InkWell(
              onTap: () async {
                // Add to cart
                            cartController.addToCart({
                              "name": name,
                              "price": price,
                              "image": image,
                              "description": description,
                            });
                // Show loading dialog
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) => Center(
                    child: CircularProgressIndicator(),
                  ),
                );

                await Future.delayed(Duration(seconds: 1)); // simulate loading

                Navigator.pop(context); // close loading dialog
                Navigator.pop(context); // close confirm dialog

                Get.snackbar("Added", "$name added to your cart!",
                                snackPosition: SnackPosition.BOTTOM);
                // Go to delivery page
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => Delivery()),
                // );
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    "Yes",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10,),
            InkWell(
              onTap: () =>  Navigator.pop(context),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    "Cancel",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            
          ],
                    );
                  }
                );
              },
              child: Container(
                width: 200,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text("Buy Now",style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.white
                  ),),
                ),
              ),
            )
        
        
          ],
        ),
      ),
    );
  }
}