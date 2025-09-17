import 'package:apna_eman/presentation/home_screen/view/home_view.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';


import 'dart:typed_data';

class DashboardLayout extends StatefulWidget {
  const DashboardLayout({super.key});

  @override
  State<DashboardLayout> createState() => _DashboardLayoutState();
}

class _DashboardLayoutState extends State<DashboardLayout> {
  int _selectedIndex = 0;

  // Screens (6 placeholders)
  final List<Widget> _screens = const [
    Center(child: Text("Dashboard Home")),
    Center(child: Text("Perfumes")),
    WomenCollectionScreen(),
    ProductUploadScreen(),
    ProductListScreen(),
    Center(child: Text("Notifications Screen")),
    HomeView(),

  ];

  // Sidebar items
  final List<String> _menuItems = [
    "Dashboard Home",
    "Perfumes ",
    "Women\'s Collection",
    "Upload product",
    "product Lists",
    "Notifications",
    "Home View"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_menuItems[_selectedIndex]), // Dynamic title
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "My Dashboard",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            for (int i = 0; i < _menuItems.length; i++)
              ListTile(
                leading: const Icon(Icons.circle),
                title: Text(_menuItems[i]),
                selected: _selectedIndex == i,
                onTap: () {
                  setState(() {
                    _selectedIndex = i;
                  });
                  Navigator.pop(context); // Close drawer after tap
                },
              ),
          ],
        ),
      ),
      body: _screens[_selectedIndex], // Only one screen at a time
    );
  }
}




class WomenCollectionScreen extends StatefulWidget {
  const WomenCollectionScreen({super.key});

  @override
  State<WomenCollectionScreen> createState() => _WomenCollectionScreenState();
}

class _WomenCollectionScreenState extends State<WomenCollectionScreen> {
  final _formKey = GlobalKey<FormState>();

  // Static categories
  final List<String> _categories = ["Perfume", "Jewelry", "Women Collection"];
  String _selectedCategory = "Perfume";

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _costController = TextEditingController();

  String? _base64Image;
  File? _imageFile;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _imageFile = File(pickedFile.path);
        _base64Image = base64Encode(bytes);
      });
    }
  }

  Future<void> _saveProduct() async {
    if (_formKey.currentState!.validate() && _base64Image != null) {
      String title = _titleController.text.trim();
      int cost = int.parse(_costController.text.trim());

      try {
        await FirebaseFirestore.instance
            .collection(_selectedCategory) // Category → Collection name
            .doc(title) // Title → Document name
            .set({
          "title": title,
          "cost": cost,
          "thumbnail": _base64Image,
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Product added successfully!")),
        );

        // Reset
        _titleController.clear();
        _costController.clear();
        setState(() {
          _imageFile = null;
          _base64Image = null;
          _selectedCategory = "Perfume";
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields & upload image")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Category Dropdown
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: _categories
                    .map((cat) => DropdownMenuItem(
                  value: cat,
                  child: Text(cat),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value!;
                  });
                },
                decoration: const InputDecoration(
                  labelText: "Select Category",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Image Picker
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: _imageFile != null
                      ? Image.file(_imageFile!, fit: BoxFit.cover)
                      : const Center(child: Text("Tap to select thumbnail")),
                ),
              ),
              const SizedBox(height: 16),

              // Title
              TextFormField(
                controller: _titleController,
                validator: (value) =>
                value!.isEmpty ? "Enter product title" : null,
                decoration: const InputDecoration(
                  labelText: "Product Title",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Cost
              TextFormField(
                controller: _costController,
                keyboardType: TextInputType.number,
                validator: (value) =>
                value!.isEmpty ? "Enter cost of product" : null,
                decoration: const InputDecoration(
                  labelText: "Product Cost",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),

              // Save Button
              ElevatedButton(
                onPressed: _saveProduct,
                child: const Text("Save Product"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// upload products


class ProductUploadScreen extends StatefulWidget {
  const ProductUploadScreen({super.key});

  @override
  State<ProductUploadScreen> createState() => _ProductUploadScreenState();
}

class _ProductUploadScreenState extends State<ProductUploadScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String _selectedCategory = "perfume"; // default
  File? _thumbnail;

  final List<String> _availableSizes = ["Small", "Medium", "Large", "XL"];
  final List<String> _selectedSizes = [];

  final List<String> _availableColors = ["Red", "Blue", "Black", "White", "Green"];
  final List<String> _selectedColors = [];

  bool _isLoading = false;

  final ImagePicker picker = ImagePicker();

  Future<void> _pickThumbnail() async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SizedBox(
        height: 120,
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Camera"),
              onTap: () async {
                Navigator.pop(context);
                final picked = await picker.pickImage(source: ImageSource.camera);
                if (picked != null) {
                  setState(() {
                    _thumbnail = File(picked.path);
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text("Gallery"),
              onTap: () async {
                Navigator.pop(context);
                final picked = await picker.pickImage(source: ImageSource.gallery);
                if (picked != null) {
                  setState(() {
                    _thumbnail = File(picked.path);
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }


  /// Convert File -> Base64 string for Firestore storage
  Future<String> _convertToBase64(File file) async {
    final bytes = await file.readAsBytes();
    return base64Encode(bytes);
  }

  Future<void> _uploadProduct() async {
    if (_titleController.text.isEmpty ||
        _priceController.text.isEmpty ||
        _thumbnail == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Title, Price, and Thumbnail are required")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Convert thumbnail to base64
      String thumbnailBase64 = await _convertToBase64(_thumbnail!);

      // Prepare product data
      final productData = {
        "title": _titleController.text.trim(),
        "price": int.parse(_priceController.text.trim()),
        "description": _descriptionController.text.trim(),
        "sizes": _selectedSizes,
        "colors": _selectedColors,
        "thumbnail": thumbnailBase64,
        "createdAt": FieldValue.serverTimestamp(),
      };

      // Save to Firestore with document ID = product title
      await FirebaseFirestore.instance
          .collection(_selectedCategory)
          .doc(_titleController.text.trim()) // Use title as document ID
          .set(productData);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Product uploaded successfully")),
      );

      // Reset form
      _titleController.clear();
      _priceController.clear();
      _descriptionController.clear();
      setState(() {
        _thumbnail = null;
        _selectedSizes.clear();
        _selectedColors.clear();
      });
    } catch (e) {
      print('*****************************$e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Dropdown
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              items: const [
                DropdownMenuItem(value: "perfume", child: Text("Perfume")),
                DropdownMenuItem(value: "jewelry", child: Text("Jewelry")),
                DropdownMenuItem(value: "womens_collection", child: Text("Women’s Collection")),
              ],
              onChanged: (val) => setState(() => _selectedCategory = val!),
              decoration: const InputDecoration(labelText: "Select Category"),
            ),

            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Product Title"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Price (PKR)"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: "Description"),
              maxLines: 3,
            ),

            const SizedBox(height: 16),
            const Text("Thumbnail (only one)"),
            GestureDetector(
              onTap: _pickThumbnail,
              child: Container(
                height: 120,
                width: double.infinity,
                color: Colors.grey[300],
                child: _thumbnail == null
                    ? const Icon(Icons.add_a_photo, size: 40)
                    : Image.file(_thumbnail!, fit: BoxFit.cover),
              ),
            ),

            const SizedBox(height: 16),


            const SizedBox(height: 16),
            const Text("Select Sizes"),
            Wrap(
              spacing: 8,
              children: _availableSizes.map((size) {
                final selected = _selectedSizes.contains(size);
                return ChoiceChip(
                  label: Text(size),
                  selected: selected,
                  onSelected: (val) {
                    setState(() {
                      if (selected) {
                        _selectedSizes.remove(size);
                      } else {
                        _selectedSizes.add(size);
                      }
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 16),
            const Text("Select Colors"),
            Wrap(
              spacing: 8,
              children: _availableColors.map((color) {
                final selected = _selectedColors.contains(color);
                return ChoiceChip(
                  label: Text(color),
                  selected: selected,
                  onSelected: (val) {
                    setState(() {
                      if (selected) {
                        _selectedColors.remove(color);
                      } else {
                        _selectedColors.add(color);
                      }
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 24),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton.icon(
              onPressed: _uploadProduct,
              icon: const Icon(Icons.upload),
              label: const Text("Upload Product"),
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 48)),
            ),
          ],
        ),
      ),
    );
  }
}


class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String _selectedCategory = "perfume";
  Set<String> favoriteProducts = {}; // store favorited product IDs

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      body: Column(
        children: [
          // Category Dropdown
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DropdownButtonFormField<String>(
              value: _selectedCategory,
              items: const [
                DropdownMenuItem(value: "perfume", child: Text("Perfume")),
                DropdownMenuItem(value: "jewelry", child: Text("Jewelry")),
                DropdownMenuItem(value: "womens_collection", child: Text("Women’s Collection")),
              ],
              onChanged: (val) => setState(() => _selectedCategory = val!),
              decoration: const InputDecoration(labelText: "Select Category"),
            ),
          ),

          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection(_selectedCategory)
                  .orderBy("createdAt", descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No products found"));
                }

                final products = snapshot.data!.docs;

                return GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.65, // taller container for image + details
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index].data() as Map<String, dynamic>;
                    final productId = products[index].id;

                    // Convert Base64 thumbnail to image
                    Uint8List? thumbnailBytes;
                    if (product["thumbnail"] != null) {
                      try {
                        thumbnailBytes = base64Decode(product["thumbnail"]);
                      } catch (_) {}
                    }

                    bool isFavorite = favoriteProducts.contains(productId);

                    return GestureDetector(
                      onTap: () {
                        // Navigate to product detail page if needed
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Image Stack with heart icon
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                  child: thumbnailBytes != null
                                      ? Image.memory(
                                    thumbnailBytes,
                                    height: MediaQuery.of(context).size.width * 0.35,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  )
                                      : Container(
                                    height: MediaQuery.of(context).size.width * 0.35,
                                    color: Colors.grey[300],
                                    child: const Icon(Icons.image_not_supported),
                                  ),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        if (isFavorite) {
                                          favoriteProducts.remove(productId);
                                        } else {
                                          favoriteProducts.add(productId);
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text("${product['title']} added to favorites"),
                                            ),
                                          );
                                        }
                                      });
                                    },
                                    child: Icon(
                                      Icons.favorite,
                                      color: isFavorite ? Colors.red : Colors.white,
                                      size: 28,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Product info (20%)
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product["title"] ?? "",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.star, color: Colors.amber, size: 14),
                                      const Icon(Icons.star, color: Colors.amber, size: 14),
                                      const Icon(Icons.star, color: Colors.amber, size: 14),
                                      const Icon(Icons.star, color: Colors.amber, size: 14),
                                      const Icon(Icons.star_border, color: Colors.amber, size: 14),
                                      const SizedBox(width: 4),
                                      const Text("4.0", style: TextStyle(fontSize: 12)),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "PKR ${product["price"] ?? ""}",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                  const SizedBox(height: 4),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: IconButton(
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                              content: Text("${product['title']} added to cart")),
                                        );
                                      },
                                      icon: const Icon(Icons.shopping_cart),
                                      color: Colors.blue,
                                    ),
                                  ),
                                ],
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
    );
  }
}
