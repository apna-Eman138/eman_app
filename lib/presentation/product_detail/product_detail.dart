import 'package:flutter/material.dart';



import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
class ProductDetailPage extends StatefulWidget {
  final String title;
  final int cost;
  final List<String> sizes;
  final List<String> colors;
  final String description;

  const ProductDetailPage({
    super.key,
    required this.title,
    required this.cost,
    required this.sizes,
    required this.colors,
    required this.description,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _quantity = 1;
  String? _selectedSize;
  String? _selectedColor;

  void _increaseQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _decreaseQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  void _showPaymentDialog() {
    showDialog(
      context: context,
      builder: (context) {
        String? selectedPayment = "Cash on Delivery";
        return AlertDialog(
          title: const Text("Choose Payment Method"),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<String>(
                    title: const Text("Cash on Delivery"),
                    value: "Cash on Delivery",
                    groupValue: selectedPayment,
                    onChanged: (value) {
                      setState(() => selectedPayment = value);
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text("Credit/Debit Card"),
                    value: "Card",
                    groupValue: selectedPayment,
                    onChanged: (value) {
                      setState(() => selectedPayment = value);
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text("Bank Transfer"),
                    value: "Bank",
                    groupValue: selectedPayment,
                    onChanged: (value) {
                      setState(() => selectedPayment = value);
                    },
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Order placed with $selectedPayment"),
                  ),
                );
              },
              child: const Text("Confirm"),
            ),
          ],
        );
      },
    );
  }

  void _addToCart() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            "${widget.title} added to cart (Qty: $_quantity, Size: $_selectedSize, Color: $_selectedColor)"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Product Image Placeholder
            Container(
              height: 200,
              color: Colors.grey[300],
              child: const Center(child: Icon(Icons.image, size: 80)),
            ),
            const SizedBox(height: 16),

            // Title & Price
            Text(
              widget.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              "PKR ${widget.cost}",
              style: const TextStyle(fontSize: 20, color: Colors.green),
            ),
            const SizedBox(height: 16),

            // Sizes
            const Text("Sizes", style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: widget.sizes
                  .map((size) => ChoiceChip(
                label: Text(size),
                selected: _selectedSize == size,
                onSelected: (selected) {
                  setState(() {
                    _selectedSize = size;
                  });
                },
              ))
                  .toList(),
            ),
            const SizedBox(height: 16),

            // Colors
            const Text("Colors", style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: widget.colors
                  .map((color) => ChoiceChip(
                label: Text(color),
                selected: _selectedColor == color,
                onSelected: (selected) {
                  setState(() {
                    _selectedColor = color;
                  });
                },
              ))
                  .toList(),
            ),
            const SizedBox(height: 16),

            // Description
            const Text("Description",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(widget.description),
            const SizedBox(height: 16),

            // Quantity Selector
            Row(
              children: [
                const Text("Quantity:",
                    style:
                    TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: _decreaseQuantity,
                  icon: const Icon(Icons.remove_circle),
                ),
                Text(
                  _quantity.toString(),
                  style: const TextStyle(fontSize: 18),
                ),
                IconButton(
                  onPressed: _increaseQuantity,
                  icon: const Icon(Icons.add_circle),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _addToCart,
                    child: const Text("Add to Cart"),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _showPaymentDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text("Buy Now"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

///
