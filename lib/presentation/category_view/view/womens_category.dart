import 'package:apna_eman/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../cart_screen/provider/cart_provider.dart';


class WomenCollectionsScreen extends StatelessWidget {
  const WomenCollectionsScreen({super.key});

  final List<Map<String, String>> categories = const [
    {"name": "Bridal Wear", "image": AppImages.gr5Image},
    {"name": "Shiffon", "image": AppImages.gr4Image},
    {"name": "Cotton", "image": AppImages.gr3Image},
    {"name": "Dhanak", "image": AppImages.gr2Image},
    {"name": "Formal Wear", "image": AppImages.gr1Image},
    // {"name": "Khaddar", "image": AppImages.gr5Image},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Women's Collections", style: TextStyle(color: Colors.white),),
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.white),
      backgroundColor: Colors.blueGrey,
      ),
      body: Container(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // two items in a row
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return GestureDetector(
              onTap: () {
                // Navigate to category collection page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CategoryCollectionScreen(
                      categoryName: category["name"]!,
                    ),
                  ),
                );
              },
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage(category["image"]!),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: Text(
                      category["name"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            blurRadius: 5,
                            color: Colors.black,
                            offset: Offset(0, 1),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// Dummy collection screen


class CategoryCollectionScreen extends StatefulWidget {
  final String categoryName;

  const CategoryCollectionScreen({super.key, required this.categoryName});

  @override
  State<CategoryCollectionScreen> createState() =>
      _CategoryCollectionScreenState();
}

class _CategoryCollectionScreenState extends State<CategoryCollectionScreen> {
  final TextEditingController _searchController = TextEditingController();

  // Dummy data for all collections
  final List<Map<String, dynamic>> _allCollections = [
    // Bridal Wear
    {
      "name": 'bridAl',
      "category": "Bridal Wear",
      "price": 120000,
      "image": AppBrImages.brd1Image,
      "rating": 4.9
    },
    {
      "name": 'bridal',
      "category": "Bridal Wear",
      "price": 150000,
      "image": AppBrImages.brd2Image,
      "rating": 4.8
    },
    // Shiffon
    {
      "name": 'Shiffon 2',
      "category": "Shiffon",
      "price": 22000,
      "image": AppBrImages.brd3Image,
      "rating": 4.7
    },
    {
      "name": 'Shiffon 1',
      "category": "Shiffon",
      "price": 25000,
      "image": AppBrImages.cot1Image,
      "rating": 4.6
    },
    // Khaddar
    {
      "name": 'khaddar 3',
      "category": "Khaddar",
      "price": 30000,
      "image": AppBrImages.cot2Image,
      "rating": 4.8
    },
    {
      "name": 'khaddar 1',
      "category": "Khaddar",
      "price": 28000,
      "image": AppBrImages.cot3Image,
      "rating": 4.7
    },

    {
      "name": 'Bridal1 ',
      "category": "Bridal Wear",
      "price": 120000,
      "image": AppBrImages.dhan1Image,
      "rating": 4.9
    },
    {
      "name": 'Bridal 1',
      "category": "Bridal Wear",
      "price": 150000,
      "image": AppBrImages.dhan2Image,
      "rating": 4.8
    },
    // Shiffon
    {
      "name": 'bridal 3',
      "category": "Shiffon",
      "price": 22000,
      "image": AppBrImages.dhan3Image,
      "rating": 4.7
    },
    {
      "name": 'bridal 4',
      "category": "Shiffon",
      "price": 25000,
      "image": AppBrImages.form1Image,
      "rating": 4.6
    },
    // Khaddar
    {
      "name": 'formal ',
      "category": "Khaddar",
      "price": 30000,
      "image": AppBrImages.form2Image,
      "rating": 4.8
    },
    {
      "name": 'formal' ,
      "category": "Khaddar",
      "price": 28000,
      "image": AppBrImages.form3Image,
      "rating": 4.7
    },
    {
      "name": 'formal' ,
      "category": "Bridal Wear",
      "price": 120000,
      "image": AppBrImages.shif1Image,
      "rating": 4.9
    },
    {
      "name": 'dhanak',
      "category": "Bridal Wear",
      "price": 150000,
      "image": AppBrImages.shif2Image,
      "rating": 4.8
    },
    // Shiffon
    {
      "name": 'dhanak',
      "category": "Shiffon",
      "price": 22000,
      "image": AppBrImages.shif3Image,
      "rating": 4.7
    },

  ];

  List<Map<String, dynamic>> _filteredCollections = [];

  @override
  void initState() {
    super.initState();
    // Initially filter items based on selected category
    _filteredCollections = _allCollections
        .where((item) => item["category"] == widget.categoryName)
        .toList();

    _searchController.addListener(() {
      filterCollections(_searchController.text);
    });
  }

  void filterCollections(String query) {
    final results = _allCollections
        .where((item) =>
    item["category"] == widget.categoryName &&
        item["name"].toString().toLowerCase().contains(query.toLowerCase()))
        .toList();

    setState(() {
      _filteredCollections = results;
    });
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: "Search ${widget.categoryName}...",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildCollectionCard(Map<String, dynamic> item) {
    bool isTapped = false;

    return StatefulBuilder(
      builder: (context, setLocalState) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 5,
                  offset: const Offset(2, 2)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  item["image"],
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        Text("${item["rating"]}",
                            style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item["name"],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          "Rs. ${item["price"]}",
                          style: const TextStyle(
                              color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            setLocalState(() => isTapped = true);
                            Future.delayed(const Duration(milliseconds: 500), () {
                              setLocalState(() => isTapped = false);
                            });

                            // Add to cart
                            Provider.of<CartProvider>(context, listen: false)
                                .addToCart(item);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "${item["name"]} added to your cart successfully"),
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
      appBar: AppBar(
        title: Text(widget.categoryName, style: TextStyle(color: Colors.white),),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: _filteredCollections.isEmpty
                ? Center(
              child: Text(
                  "No items found in ${widget.categoryName} category"),
            )
                : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: _filteredCollections.length,
              itemBuilder: (context, index) {
                return _buildCollectionCard(_filteredCollections[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
