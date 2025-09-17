import 'package:flutter/material.dart';

class SimilarProductsScreen extends StatelessWidget {
  final String brandName;
  final String category;

  const SimilarProductsScreen({
    super.key,
    required this.brandName,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    // Simulated list of products (in real app, you might fetch this from a backend or database)
    final allProducts = [
      {'brand': 'Khaadi', 'category': 'Women', 'name': 'Khaadi Kurti'},
      {'brand': 'J.', 'category': 'Perfume', 'name': 'J. Fragrance'},
      {'brand': 'Armani', 'category': 'Perfume', 'name': 'Armani Eau de Parfum'},
      {'brand': 'Almas', 'category': 'Jewelry', 'name': 'Almas Ring'},
      {'brand': 'Khaadi', 'category': 'Women', 'name': 'Khaadi Scarf'},
      // Add more dummy products
    ];

    // Filter based on brand
    final relatedProducts = allProducts.where((product) =>
    product['brand'] == brandName && product['category'] == category
    ).toList();

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.brown,
        title: Text('Products by $brandName', style: TextStyle(color: Colors.white),),
      ),
      body: ListView.builder(
        itemCount: relatedProducts.length,
        itemBuilder: (context, index) {
          final product = relatedProducts[index];
          return ListTile(
            title: Text(product['name']!),
            subtitle: Text('${product['brand']} - ${product['category']}'),
          );
        },
      ),
    );
  }
}
