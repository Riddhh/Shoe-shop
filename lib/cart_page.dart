import 'package:flutter/material.dart';
import 'package:flutterproject/delivery.dart';
import 'package:get/get.dart';
import 'package:flutterproject/cart_controller.dart';

class CartPage extends StatelessWidget {
  final CartController cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return const Center(child: Text("Your cart is empty."));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartController.cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartController.cartItems[index];
                  return ListTile(
                    leading: Image.network(item["image"], width: 50),
                    title: Text(item["name"]),
                    subtitle: Text("\$${item["price"]}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => cartController.removeFromCart(item),
                    ),
                  );
                },
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.only(bottom: 20, left: 15, right: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "\$${cartController.cartItems.fold<double>(
                      0,
                      (sum, item) =>
                          sum + (item["price"] as num).toDouble(),
                    ).toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    useRootNavigator: true, // 👈 important
                    builder: (BuildContext dialogContext) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        title: const Text("Confirm Purchase"),
                        content: const Text(
                            "Are you sure you want to buy these items?"),
                        actions: [
                          // ✅ YES BUTTON
                          InkWell(
                            onTap: () async {
                              // close confirm dialog
                              Navigator.of(dialogContext, rootNavigator: true)
                                  .pop();

                              // show loading dialog
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                useRootNavigator: true,
                                builder: (BuildContext loadingContext) {
                                  return const Center(
                                      child: CircularProgressIndicator());
                                },
                              );

                              // simulate processing
                              await Future.delayed(
                                  const Duration(seconds: 2));

                              // close loading spinner
                              Navigator.of(context, rootNavigator: true).pop();

                              // clear cart (optional)
                              cartController.cartItems.clear();

                              // navigate to delivery page
                              if (context.mounted) {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => Delivery()));
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                "Yes",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          // ❌ CANCEL BUTTON
                          InkWell(
                            onTap: () {
                              Navigator.of(dialogContext, rootNavigator: true)
                                  .pop();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                "Cancel",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Container(
                  width: 200,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: const Color(0xFF1A73A4),
                  ),
                  child: const Center(
                    child: Text(
                      "Buy Now",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
