import 'package:flutter/material.dart';
import 'package:gadget_sy/config/constants/textstyles.dart';
import 'package:gadget_sy/screens/auth/login.dart';
import 'package:gadget_sy/screens/auth/signup.dart';
import 'package:gadget_sy/screens/onboarding/onboarding2.dart';

// Third Onboarding Screen: Exclusive Deals
class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(
        context,
      ).colorScheme.background.withOpacity(0.9),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 2),
            Image.asset(
              'assets/images/onboard3.png',
              width:
                  MediaQuery.of(context).size.width *
                  0.8, // Responsive: 80% of screen width
              height:
                  MediaQuery.of(context).size.height *
                  0.5, // Responsive: 50% of screen height (adjust as needed)
            ),
            const SizedBox(height: 20),
            Text(
              'Exclusive Deals',
              style: AppTextStyles.heading1(context),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Enjoy special offers, discounts, and promotions tailored just for you.',
                style: AppTextStyles.bodymedium(
                  context,
                ).copyWith(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
            const Spacer(flex: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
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
                const SizedBox(width: 8),
                Container(
                  width: 12,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => OnboardingScreen2()),
                      );
                    },
                    child: Text(
                      'Previous',
                      style: AppTextStyles.bodymedium(
                        context,
                      ).copyWith(color: Colors.grey),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const Signup()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(12),
                    ),
                    child: Text(
                      'Get Started',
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
