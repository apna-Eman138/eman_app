import 'package:flutter/material.dart';
import 'package:motion_tab_bar/MotionTabBar.dart';
import 'package:motion_tab_bar/MotionTabBarController.dart';
import 'package:provider/provider.dart';
import '../../../widgets/animated_searchBar.dart';
import '../../../widgets/carousel_slider.dart';
import '../../../widgets/custom_categories.dart';
import '../../auth_screens/login/provider/login_provider.dart';
import '../../cart_screen/provider/cart_provider.dart';
import '../../cart_screen/view/cart_view.dart';
import '../../dashboard/dashboard.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> with TickerProviderStateMixin {
  late MotionTabBarController _motionTabBarController;

  @override
  void initState() {
    super.initState();
    _motionTabBarController = MotionTabBarController(
      initialIndex: 1,
      length: 4,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _motionTabBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      bottomNavigationBar: MotionTabBar(
        controller: _motionTabBarController,
        initialSelectedTab: "Home",
        labels: const ["Home", "Categories", "Perfumes", "Chat"],
        icons: const [Icons.home, Icons.category, Icons.bolt, Icons.chat],
        tabSize: 40,
        tabBarHeight: 45,
        textStyle: const TextStyle(
          fontSize: 12,
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
        tabIconColor: Colors.blueGrey,
        tabIconSize: 28.0,
        tabIconSelectedSize: 26.0,
        tabSelectedColor: Colors.teal,
        tabIconSelectedColor: Colors.white,
        tabBarColor: Colors.white,
        onTabItemSelected: (int value) {
          setState(() {
            _motionTabBarController.index = value;
          });
        },
      ),

      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => DashboardLayout()));
          },
          child: const Text(
            'Eman Fashion',
            style: TextStyle(color: Colors.white),
          ),
        ),
        elevation: 0,
        scrolledUnderElevation: 100,
        actions: [
          const AnimatedSearchBar(),
          const SizedBox(width: 10),

          // Use Flutter's built-in Badge (material)
          Badge(
            // label content shown inside the badge (1-4 chars typically)
            label: Text(
              "${cart.cartItems.length}",
              style: const TextStyle(color: Colors.white, fontSize: 10),
            ),
            // show only when there are items
            isLabelVisible: cart.cartItems.isNotEmpty,
            backgroundColor: Colors.red,

            offset: const Offset(-6, 4),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CartScreen()),
                );
              },
              icon: const Icon(Icons.add_shopping_cart_outlined, color: Colors.white),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Collective Fabrics',
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Times New Roman',
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 14),
              const CustomCategories(),
              const SizedBox(height: 20),
              const Text(
                'Latest Fabrics',
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Times New Roman',
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 28),
              AttractiveCarousel(),
            ],
          ),
        ),
      ),
    );
  }
}

