
import 'package:apna_eman/extensions/empty_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/cart_provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool isEditMode = false;
  Set<int> selectedIndexes = {};

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopping Cart", style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
        foregroundColor: Colors.black,
        actions: [
          if (cart.cartItems.isNotEmpty)
            Container(
              width: 60,
              height: 34,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Colors.white
              ),
              child: TextButton(
                onPressed: () {
                  setState(() {
                    isEditMode = !isEditMode;
                    selectedIndexes.clear();
                  });
                },
                child: Text(
                  isEditMode ? "Done" : "Edit",
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
            ),
          10.widthBox
        ],
      ),
      body: cart.cartItems.isEmpty
          ? const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.remove_shopping_cart,
                size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text("Nothing in your cart",
                style: TextStyle(fontSize: 16)),
          ],
        ),
      )
          : Column(
        children: [
          // ✅ Items count


          // ✅ Cart Items
          Expanded(
            child: ListView.builder(
              itemCount: cart.cartItems.length,
              itemBuilder: (context, index) {
                final item = cart.cartItems[index];
                final isSelected = selectedIndexes.contains(index);

                return GestureDetector(
                  onTap: isEditMode
                      ? () {
                    setState(() {
                      if (isSelected) {
                        selectedIndexes.remove(index);
                      } else {
                        selectedIndexes.add(index);
                      }
                    });
                  }
                      : null,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color:
                      isSelected ? Colors.blue.shade50 : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 4,
                            spreadRadius: 2)
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ✅ Checkbox only in edit mode
                        if (isEditMode)
                          Checkbox(
                            value: isSelected,
                            onChanged: (value) {
                              setState(() {
                                if (value == true) {
                                  selectedIndexes.add(index);
                                } else {
                                  selectedIndexes.remove(index);
                                }
                              });
                            },
                          ),

                        // ✅ Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            item["image"],
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),

                        // ✅ Name + details + price
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item["name"],
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text(
                                "Item #${index + 12345}",
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "\$${item["price"].toStringAsFixed(2)}",
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),

                        // ✅ Quantity (hidden in edit mode)
                        if (!isEditMode)
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                    Icons.remove_circle_outline),
                                onPressed: item["quantity"] > 1
                                    ? () {
                                  cart.decreaseQuantity(index);
                                }
                                    : null, // ✅ disabled if 1
                              ),
                              Text(
                                "${item["quantity"]}",
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              IconButton(
                                icon: const Icon(
                                    Icons.add_circle_outline),
                                onPressed: () {
                                  cart.increaseQuantity(index);
                                },
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // ✅ Subtotal (hidden in edit mode)
          if (!isEditMode) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Sub total",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                  Text(
                    "\$${cart.totalAmount.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  Text(
                    "(Total does not include shipping)",
                    style: TextStyle(
                        color: Colors.grey.shade600, fontSize: 12),
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "${cart.cartItems.length} items in cart",
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          // ✅ Checkout buttons (hidden in edit mode)
          if (!isEditMode)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // SizedBox(
                  //   width: double.infinity,
                  //   child: ElevatedButton(
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: Colors.black,
                  //       padding:
                  //       const EdgeInsets.symmetric(vertical: 14),
                  //     ),
                  //     onPressed: () {},
                  //     child: const Text("Check out",
                  //         style: TextStyle(
                  //             fontSize: 16, color: Colors.white)),
                  //   ),
                  // ),
                  // const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding:
                        const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: Colors.blue),
                      ),
                      onPressed: () {},
                      child: const Text("Check out with PayPal",
                          style: TextStyle(fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Continue shopping",
                        style: TextStyle(fontSize: 14)),
                  ),
                ],
              ),
            ),
        ],
      ),

      // ✅ Bottom bar only in edit mode
      bottomNavigationBar: isEditMode
          ? Container(
        color: Colors.white,
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    selectedIndexes.clear();
                    isEditMode = false;
                  });
                },
                child: const Text("Cancel"),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: selectedIndexes.isEmpty
                    ? null
                    : () {
                  final toDelete = selectedIndexes.toList();
                  cart.removeSelectedItems(toDelete);
                  setState(() {
                    selectedIndexes.clear();
                    isEditMode = false;
                  });
                },
                child: const Text("Delete"),
              ),
            ),
          ],
        ),
      )
          : null,
    );
  }
}
