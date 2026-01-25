import 'package:flutter/material.dart';
import 'package:gadget_sy/config/constants/textstyles.dart';



// FavoritesScreen
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy favorite items. In a real app, use state management to fetch favorites.
    final List<Map<String, String>> favoriteItems = [
      {
        'title': 'Hp Pavilion Core i7',
        'price': '₦700,000',
        'image': 'assets/images/laptop.png',
      },
      {
        'title': 'Oculus vr2 headset',
        'price': '₦250,000',
        'image': 'assets/images/vr.png',
      },
    ];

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
                  Icons.arrow_back,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
                title: Text(
                  'My Favorites',
                  style: AppTextStyles.bodymedium(context),
                ),
                centerTitle: true,
              ),

              const SizedBox(height: 20),

              // FAVORITES GRID
              if (favoriteItems.isEmpty)
                Center(
                  child: Text(
                    'No favorites yet',
                    style: AppTextStyles.bodymedium(context).copyWith(color: Colors.grey),
                  ),
                )
              else
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 20,
                  children: favoriteItems.map((item) {
                    return _favoriteProductCard(
                      context,
                      title: item['title']!,
                      price: item['price']!,
                      image: item['image']!,
                      onRemove: () {
                        // TODO: Remove from favorites in state management
                      },
                    );
                  }).toList(),
                ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------------
  // FAVORITE PRODUCT CARD (similar to home product card, but with remove favorite)
  // -------------------------
  Widget _favoriteProductCard(
    BuildContext context, {
    required String title,
    required String price,
    required String image,
    required VoidCallback onRemove,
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
          // Discount + Favorite (now filled heart for remove)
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
              IconButton(
                icon: const Icon(
                  Icons.favorite,
                  color: Colors.red,
                  size: 20,
                ),
                onPressed: onRemove,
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
}