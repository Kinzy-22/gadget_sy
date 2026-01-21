import 'package:flutter/material.dart';
import 'package:gadget_sy/config/constants/textstyles.dart';
// Assuming 'package:gadget_sy/config/constants/textstyles.dart' exists; if not, replace with Theme.of(context).textTheme.headlineMedium or similar

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // APP BAR
              AppBar(
                backgroundColor: Theme.of(context).colorScheme.background,
                elevation: 0,
                leading: Icon(
                  Icons.menu,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: Icon(
                      Icons.notifications_none,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),

              // CATEGORIES TITLE
              Text(
                "Categories",
                style: AppTextStyles.bodymedium(
                  context,
                ), // Assuming this is defined; otherwise use Theme.of(context).textTheme.headlineMedium
              ),

              SizedBox(height: 10),
              // CATEGORY CHIPS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _categoryChipDark(context, "Laptops"),
                  _categoryChip(context, "Phones"),
                  _categoryChip(context, "Electronics"),
                  _categoryChip(context, "Gaming"),
                ],
              ),

              const SizedBox(height: 20),

              // SEARCH BAR
              _searchBar(context),

              const SizedBox(height: 25),

              // PROMO BANNER
              _promoBanner(context),

              const SizedBox(height: 20),

              // PRODUCT GRID
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 20,
                children: [
                  _productCard(
                    context,
                    title: "Hp Pavilion Core i7",
                    price: "₦700,000",
                    image: "assets/images/laptop.png",
                  ),
                  _productCard(
                    context,
                    title: "iPhone 12 mini",
                    price: "₦400,000",
                    image: "assets/images/apple.png",
                  ),
                  _productCard(
                    context,
                    title: "LG Led 32\" Tv",
                    price: "₦120,000",
                    image: "assets/images/tv.png",
                  ),
                  _productCard(
                    context,
                    title: "Oculus vr2 headset",
                    price: "₦250,000",
                    image: "assets/images/vr.png",
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),

      // BOTTOM NAV
      bottomNavigationBar: _bottomNavBar(context),
    );
  }

  // -------------------------
  // CATEGORY CHIP
  // -------------------------
  Widget _categoryChip(BuildContext context, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: AppTextStyles.small(context).copyWith(color: Colors.grey),
      ),
    );
  }

  Widget _categoryChipDark(BuildContext context, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: AppTextStyles.small(
          context,
        ).copyWith(color: Theme.of(context).colorScheme.onBackground),
      ),
    );
  }

  // -------------------------
  // SEARCH BAR
  // -------------------------
  Widget _searchBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                prefixIcon: Icon(
                  Icons.search,
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
                hintText: "Search",
                hintStyle: TextStyle(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.5),
                  fontSize: 20,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.menu),
        ),
      ],
    );
  }

  // -------------------------
  // PROMO BANNER
  // -------------------------
  Widget _promoBanner(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 240,
          width: double.infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.all(1),
          child: Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(),
            child: Image.asset(
              'assets/images/promo_banner.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
        Positioned(
          top: -15,
          left: 20,
          child: Transform.rotate(
            angle: -0.05, // Slight tilt for hanging effect
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red.shade600,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              // child: const Text(
              //   "Special Offer",
              //   style: TextStyle(
              //     color: Colors.white,
              //     fontSize: 16,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
            ),
          ),
        ),
        // Add banner product images here if assets are available, e.g.:
        // Positioned(
        //   right: 0,
        //   bottom: 0,
        //   child: Image.asset('assets/banner_products.png', height: 150, fit: BoxFit.contain),
        // ),
      ],
    );
  } // -------------------------

  // PRODUCT CARD
  // -------------------------
  Widget _productCard(
    BuildContext context, {
    required String title,
    required String price,
    required String image,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Discount + Favorite
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 159, 39, 37),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "30% off",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      const Color.fromARGB(255, 4, 18, 34), // change to your card color if needed
                ),
                child: Center(
                  child: Icon(
                    Icons.favorite_border,
                    color: Colors.grey[400],
                    size: 20,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // PRODUCT IMAGE
          Expanded(child: Image.asset(image, fit: BoxFit.contain)),

          const SizedBox(height: 10),

          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onBackground,
            ),
          ),

          const SizedBox(height: 4),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
              const Icon(
                Icons.add_shopping_cart_outlined,
                color: Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // -------------------------
  // BOTTOM NAV
  // -------------------------
  Widget _bottomNavBar(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor: Theme.of(context).colorScheme.onBackground,
      unselectedItemColor: Colors.grey[600],
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
    );
  }
}
