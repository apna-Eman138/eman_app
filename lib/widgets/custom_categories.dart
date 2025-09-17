import 'package:apna_eman/presentation/home_screen/view/home_view.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_images.dart';
import '../presentation/cart_screen/provider/cart_provider.dart';
import '../presentation/cart_screen/view/cart_view.dart';
import '../presentation/category_view/view/womens_category.dart';
import '../presentation/product_detail/perfumes.dart';
import 'dart:convert';
import 'dart:typed_data';


class CustomCategories extends StatelessWidget {
  const CustomCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade200,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 8),

            // Women's Stuff
            _CategoryItem(
              image: AppImages.c2Image,
              title: "Women's Stuff",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WomenCollectionsScreen()),
                );
              },
            ),

            // Jewelry
            _CategoryItem(
              image: AppPrImages.jw6Image,
              title: "Jewelry",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const JewelryScreen()),
                );
              },
            ),

            // Perfumes
            _CategoryItem(
              image: AppImages.perfumeImage,
              title: "Perfumes",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Perfumes()),
                );
              },
            ),

            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String image;
  final String title;
  final VoidCallback onTap;

  const _CategoryItem({
    required this.image,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 50,
              width: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.black,
                fontFamily: 'Times New Roman',
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// *************************** ******************************* ***************************** *****************************

/// *************************** ******************************* ***************************** *****************************


// class Perfumes extends StatelessWidget {
//   const Perfumes({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//           title: const Text("Perfumes",  style: TextStyle(color: Colors.white),),
//         backgroundColor: Colors.blueGrey,
//         centerTitle: true,
//         iconTheme: IconThemeData(color: Colors.white),
//       ),
//       body: const Center(child: Text("Perfumes Screen")),
//     );
//   }
// }

// your cart provider

class JewelryScreen extends StatefulWidget {
  const JewelryScreen({super.key});

  @override
  State<JewelryScreen> createState() => _JewelryScreenState();
}

class _JewelryScreenState extends State<JewelryScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _allJewelry = [];
  List<Map<String, dynamic>> _filteredJewelry = [];

  @override
  void initState() {
    super.initState();
    _fetchJewelry();
    _searchController.addListener(() {
      _filterJewelry(_searchController.text);
    });
  }

  void _fetchJewelry() {
    FirebaseFirestore.instance
        .collection('jewelry')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      final List<Map<String, dynamic>> temp = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id; // keep doc id
        return data;
      }).toList();

      setState(() {
        _allJewelry = temp;
        _filteredJewelry = temp;
      });
    });
  }

  void _filterJewelry(String query) {
    final results = _allJewelry.where((item) {
      final name = item["title"].toString().toLowerCase();
      return name.contains(query.toLowerCase());
    }).toList();

    setState(() {
      _filteredJewelry = results;
    });
  }

  Widget _buildSearchBar() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(25),
      ),
      child: TextField(
        controller: _searchController,
        decoration: const InputDecoration(
          hintText: "Search jewelry...",
          border: InputBorder.none,
          icon: Icon(Icons.search),
        ),
      ),
    );
  }

  Widget _buildJewelryCard(Map<String, dynamic> jewelry) {
    bool isTapped = false;

    // Convert base64 thumbnail to Uint8List
    Uint8List? thumbnailBytes;
    if (jewelry["thumbnail"] != null) {
      try {
        thumbnailBytes = base64Decode(jewelry["thumbnail"]);
      } catch (_) {}
    }

    return StatefulBuilder(
      builder: (context, setLocalState) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.shade300, blurRadius: 5, offset: const Offset(2, 2)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image with heart icon
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: thumbnailBytes != null
                        ? Image.memory(
                      thumbnailBytes,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                        : Container(
                      height: 150,
                      color: Colors.grey[300],
                      child: const Icon(Icons.image_not_supported),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${jewelry["title"]} added to favorites"),
                          ),
                        );
                        setLocalState(() {}); // optionally handle favorite state
                      },
                      child: const Icon(Icons.favorite_border, color: Colors.white, size: 28),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Rating stars (default 4.5)
                    Row(
                      children: const [
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        Icon(Icons.star_border, color: Colors.amber, size: 16),
                        SizedBox(width: 4),
                        Text("4.5", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      jewelry["title"] ?? "",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          "Rs. ${jewelry["price"] ?? ""}",
                          style: const TextStyle(
                              color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            setLocalState(() => isTapped = true);
                            Future.delayed(const Duration(milliseconds: 500),
                                    () => setLocalState(() => isTapped = false));

                            // Add to CartProvider
                            Provider.of<CartProvider>(context, listen: false)
                                .addToCart(jewelry);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "${jewelry["title"]} added to your cart successfully"),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          child: Icon(
                            Icons.add_shopping_cart,
                            color: isTapped ? Colors.green : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Priceless Jewelry", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: _filteredJewelry.isEmpty
                ? const Center(child: Text("No jewelry found"))
                : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: _filteredJewelry.length,
              itemBuilder: (context, index) {
                return _buildJewelryCard(_filteredJewelry[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}



// make sure this exists



