import 'package:flutter/material.dart';
import 'package:gadget_sy/config/constants/textstyles.dart';
import 'package:gadget_sy/screens/onboarding/onboarding2.dart';
import 'package:gadget_sy/screens/onboarding/onboarding3.dart'; // Assuming this exists from your HomeScreen

// First Onboarding Screen: Welcome
class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background.withOpacity(
        0.9,
      ), // Light background similar to image
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Illustration (Placeholder: Use your asset or vector icon)
            const Spacer(flex: 2),
            Image.asset(
              'assets/images/onboard1.png',
              width: MediaQuery.of(context).size.width * 0.8,  // Responsive: 80% of screen width
              height: MediaQuery.of(context).size.height * 0.5,  // Responsive: 50% of screen height (adjust as needed)
            ),
            const SizedBox(height: 30),
            // Title
            Text(
              'Welcome to Gadget SY',
              style: AppTextStyles.heading1(
                context,
              ), // Adjust based on your styles
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Discover the latest gadgets and electronics at unbeatable prices.',
                style: AppTextStyles.body(context).copyWith(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
            const Spacer(flex: 1),
            // Pagination Dots (Static for single screen, or manage via parent)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 12,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Navigation Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => OnboardingScreen3()),
                      );
                    },
                    child: Text(
                      'Skip',
                      style: AppTextStyles.bodymedium(
                        context,
                      ).copyWith(color: Colors.grey),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => OnboardingScreen2()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Next',
                      style: AppTextStyles.bodymedium(
                        context,
                      ).copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
