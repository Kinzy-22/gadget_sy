import 'package:flutter/material.dart';
import 'package:gadget_sy/config/constants/textstyles.dart';




// ProfileScreen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy user data. In a real app, fetch from auth or state management.
    const String userName = 'John Doe';
    const String userEmail = 'john.doe@example.com';

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // APP BAR
              AppBar(
                backgroundColor: Theme.of(context).colorScheme.background,
                elevation: 0,
                title: Text(
                  'Profile',
                  style: AppTextStyles.bodymedium(context),
                ),
                centerTitle: true,
                actions: [
                  IconButton(
                    icon: Icon(
                      Icons.settings,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                    onPressed: () {
                      // TODO: Navigate to settings
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // PROFILE PICTURE
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Theme.of(context).cardColor,
                  child: const Icon(
                    Icons.person,
                    size: 60,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // USER NAME
              Center(
                child: Text(
                  userName,
                  style: AppTextStyles.bodymedium(context).copyWith(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 4),

              // USER EMAIL
              Center(
                child: Text(
                  userEmail,
                  style: AppTextStyles.small(context).copyWith(color: Colors.grey),
                ),
              ),

              const SizedBox(height: 30),

              // PROFILE OPTIONS
              _profileOption(
                context,
                icon: Icons.shopping_bag_outlined,
                title: 'My Orders',
                onTap: () {
                  // TODO: Navigate to orders screen
                },
              ),
              _profileOption(
                context,
                icon: Icons.payment,
                title: 'Payment Methods',
                onTap: () {
                  // TODO: Navigate to payment methods
                },
              ),
              _profileOption(
                context,
                icon: Icons.location_on_outlined,
                title: 'Shipping Addresses',
                onTap: () {
                  // TODO: Navigate to addresses
                },
              ),
              _profileOption(
                context,
                icon: Icons.help_outline,
                title: 'Help & Support',
                onTap: () {
                  // TODO: Navigate to help
                },
              ),
              _profileOption(
                context,
                icon: Icons.logout,
                title: 'Logout',
                onTap: () {
                  // TODO: Handle logout
                },
                isDestructive: true,
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------------
  // PROFILE OPTION TILE
  // -------------------------
  Widget _profileOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : Theme.of(context).colorScheme.onBackground,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? Colors.red : Theme.of(context).colorScheme.onBackground,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}