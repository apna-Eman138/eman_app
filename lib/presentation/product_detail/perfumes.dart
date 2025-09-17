import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_images.dart';
import '../cart_screen/provider/cart_provider.dart';
import '../category_view/view/category_view.dart';


class Perfumes extends StatefulWidget {
  const Perfumes({super.key});

  @override
  State<Perfumes> createState() => _PerfumesState();
}

class _PerfumesState extends State<Perfumes> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _allPerfumes = [
    {"name": "Dior Sauvage", "price": 25000, "image": AppPrImages.pr1Image, "rating": 4.8},
    {"name": "Chanel No.5", "price": 30000, "image": AppPrImages.pr2Image, "rating": 4.7},
    {"name": "Gucci Bloom", "price": 18000, "image": AppPrImages.pr3Image, "rating": 4.6},
    {"name": "Versace Eros", "price": 22000, "image": AppPrImages.pr4Image, "rating": 4.5},
    {"name": "Tom Ford Black Orchid", "price": 35000, "image": AppPrImages.pr5Image, "rating": 4.9},
    {"name": "Armani Code", "price": 27000, "image": AppPrImages.pr6Image, "rating": 4.6},
  ];

  List<Map<String, dynamic>> _filteredPerfumes = [];

  @override
  void initState() {
    super.initState();
    _filteredPerfumes = _allPerfumes;
    _searchController.addListener(() {
      filterPerfumes(_searchController.text);
    });
  }

  void filterPerfumes(String query) {
    final results = _allPerfumes.where((perfume) {
      final name = perfume["name"].toString().toLowerCase();
      return name.contains(query.toLowerCase());
    }).toList();

    setState(() {
      _filteredPerfumes = results;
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
          hintText: "Search perfumes...",
          border: InputBorder.none,
          icon: Icon(Icons.search),
        ),
      ),
    );
  }

  // Widget _buildPerfumeCard(Map<String, dynamic> perfume) {
  //   bool isTapped = false;
  //
  //   return StatefulBuilder(
  //     builder: (context, setLocalState) {
  //       return Container(
  //         decoration: BoxDecoration(
  //           color: Colors.white,
  //           borderRadius: BorderRadius.circular(12),
  //           boxShadow: [
  //             BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: const Offset(2, 2)),
  //           ],
  //         ),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             ClipRRect(
  //               borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
  //               child: Image.asset(
  //                 perfume["image"],
  //                 height: 150,
  //                 width: double.infinity,
  //                 fit: BoxFit.cover,
  //               ),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.all(8.0),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   // Rating stars
  //                   Row(
  //                     children: [
  //                       const Icon(Icons.star, color: Colors.amber, size: 16),
  //                       Text("${perfume["rating"]}", style: const TextStyle(fontSize: 12)),
  //                     ],
  //                   ),
  //                   const SizedBox(height: 5),
  //                   Text(
  //                     perfume["name"],
  //                     style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
  //                     maxLines: 1,
  //                     overflow: TextOverflow.ellipsis,
  //                   ),
  //                   const SizedBox(height: 5),
  //                   Row(
  //                     children: [
  //                       Text(
  //                         "Rs. ${perfume["price"]}",
  //                         style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
  //                       ),
  //                       const Spacer(),
  //                       GestureDetector(
  //                         onTap: () {
  //                           setLocalState(() => isTapped = true);
  //
  //                           Future.delayed(const Duration(milliseconds: 500), () {
  //                             setLocalState(() => isTapped = false);
  //                           });
  //
  //                           // ✅ Add to CartProvider
  //                           Provider.of<CartProvider>(context, listen: false).addToCart(perfume);
  //
  //                           ScaffoldMessenger.of(context).showSnackBar(
  //                             SnackBar(
  //                               content: Text("${perfume["name"]} added to your cart successfully"),
  //                               duration: const Duration(seconds: 2),
  //                             ),
  //                           );
  //                         },
  //                         child: Icon(
  //                           Icons.add_shopping_cart,
  //                           color: isTapped ? Colors.green : Colors.black54,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  Widget _buildPerfumeCard(Map<String, dynamic> perfume) {
    bool isTapped = false;

    return StatefulBuilder(
      builder: (context, setLocalState) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: const Offset(2, 2)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Product Image with onTap
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        title: perfume["name"],
                        cost: perfume["price"],
                        sizes: ["S", "M", "L"], // Example sizes
                        colors: ["Red", "Black", "White"], // Example colors
                        description: "This is a detailed description of ${perfume["name"]}.",
                      ),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.asset(
                    perfume["image"],
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Info Section
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Rating stars
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        Text("${perfume["rating"]}", style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      perfume["name"],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          "Rs. ${perfume["price"]}",
                          style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            setLocalState(() => isTapped = true);

                            Future.delayed(const Duration(milliseconds: 500), () {
                              setLocalState(() => isTapped = false);
                            });

                            // ✅ Add to CartProvider
                            Provider.of<CartProvider>(context, listen: false).addToCart(perfume);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("${perfume["name"]} added to your cart successfully"),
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
        title: const Text("Eman Perfumes", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: _filteredPerfumes.isEmpty
                ? const Center(child: Text("No perfumes found"))
                : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: _filteredPerfumes.length,
              itemBuilder: (context, index) {
                return _buildPerfumeCard(_filteredPerfumes[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}