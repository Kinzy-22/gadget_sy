import 'package:flutter/material.dart';
import 'package:gadget_sy/config/constants/textstyles.dart';


// New CartScreen
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // For now, using dummy cart items. In a real app, this would come from state management (e.g., Provider, Riverpod, Bloc).
    // Each item has title, price, image, quantity.
    final List<Map<String, dynamic>> cartItems = [
      {
        'title': 'Hp Pavilion Core i7',
        'price': 700000,
        'image': 'assets/images/laptop.png',
        'quantity': 1,
      },
      {
        'title': 'iPhone 12 mini',
        'price': 400000,
        'image': 'assets/images/apple.png',
        'quantity': 2,
      },
    ];

    double total = cartItems.fold(0, (sum, item) => sum + (item['price'] * item['quantity']));

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // APP BAR (similar to Home, but with cart title)
              AppBar(
                backgroundColor: Theme.of(context).colorScheme.background,
                elevation: 0,
                leading: Icon(
                  Icons.arrow_back,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
                title: Text(
                  'My Cart',
                  style: AppTextStyles.bodymedium(context),
                ),
                centerTitle: true,
              ),

              const SizedBox(height: 20),

              // CART ITEMS LIST
              if (cartItems.isEmpty)
                Center(
                  child: Text(
                    'Your cart is empty',
                    style: AppTextStyles.bodymedium(context).copyWith(color: Colors.grey),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    return _cartItemCard(
                      context,
                      title: item['title'],
                      price: '₦${item['price'].toStringAsFixed(0)}',
                      image: item['image'],
                      quantity: item['quantity'],
                      onQuantityChanged: (newQuantity) {
                        // TODO: Update quantity in state management
                      },
                      onRemove: () {
                        // TODO: Remove item from cart in state management
                      },
                    );
                  },
                ),

              const SizedBox(height: 20),

              // TOTAL AND CHECKOUT
              if (cartItems.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: AppTextStyles.bodymedium(context),
                          ),
                          Text(
                            '₦${total.toStringAsFixed(0)}',
                            style: AppTextStyles.bodymedium(context).copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          // TODO: Navigate to checkout or process payment
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text(
                          'Checkout',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------------
  // CART ITEM CARD
  // -------------------------
  Widget _cartItemCard(
    BuildContext context, {
    required String title,
    required String price,
    required String image,
    required int quantity,
    required ValueChanged<int> onQuantityChanged,
    required VoidCallback onRemove,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // IMAGE
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(image: AssetImage(image), fit: BoxFit.contain),
            ),
          ),

          const SizedBox(width: 16),

          // DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  price,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
          ),

          // QUANTITY AND REMOVE
          Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () => onQuantityChanged(quantity > 1 ? quantity - 1 : 1),
                  ),
                  Text('$quantity'),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: () => onQuantityChanged(quantity + 1),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: onRemove,
              ),
            ],
          ),
        ],
      ),
    );
  }
  }