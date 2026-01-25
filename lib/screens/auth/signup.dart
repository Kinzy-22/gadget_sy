import 'package:flutter/material.dart';
import 'package:gadget_sy/config/constants/textstyles.dart';
import 'package:gadget_sy/layout/main_layout.dart';
import 'package:gadget_sy/screens/auth/login.dart';
import 'package:gadget_sy/screens/home/homescreen.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Theme.of(
        context,
      ).colorScheme.background.withOpacity(0.9),
      body: SafeArea(
        child: Column(
          children: [
            // ================= HEADER SECTION =================
            Container(
              height: size.height * 0.32,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(80),
                ),
              ),
              child: Center(
                child: Text('Signup', style: AppTextStyles.heading1(context)),
              ),
            ),

            const SizedBox(height: 24),

            // ================= FORM =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Email
                  Text('First Name', style: AppTextStyles.bodymedium(context)),
                  const SizedBox(height: 6),
                  _inputField(hint: 'Eddy', context: context),

                  const SizedBox(height: 16),

                  // Email
                  Text('Last Name', style: AppTextStyles.bodymedium(context)),
                  const SizedBox(height: 6),
                  _inputField(hint: 'Ben', context: context),

                  const SizedBox(height: 16),

                  // Email
                  Text('E-mail', style: AppTextStyles.bodymedium(context)),
                  const SizedBox(height: 6),
                  _inputField(hint: 'hello@dream.com', context: context),

                  const SizedBox(height: 16),

                  // Password
                  Text('Password', style: AppTextStyles.bodymedium(context)),
                  const SizedBox(height: 6),
                  _inputField(
                    hint: '********',
                    isPassword: true,
                    context: context,
                  ),

                  const SizedBox(height: 8),

                  // Forgot password
                  // Align(
                  //   alignment: Alignment.centerRight,
                  //   child: Text(
                  //     'Forget Password?',
                  //     style: AppTextStyles.body(context)
                  //         .copyWith(color: Colors.grey),
                  //   ),
                  // ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ================= LOGIN BUTTON =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const MainLayout()),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'Sign up',
                    style: AppTextStyles.bodymedium(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),

            const Spacer(),

            // ================= FOOTER =================
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have any account? ",
                    style: AppTextStyles.body(context),
                  ),
                  TextButton(
                    child: Text(
                      'Login',
                      style: AppTextStyles.bodymedium(
                        context,
                      ).copyWith(color: Theme.of(context).colorScheme.primary),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => LoginScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INPUT FIELD WIDGET =================
  Widget _inputField({
    required String hint,
    bool isPassword = false,
    required BuildContext context,
  }) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        border: Border.all(color: ColorScheme.of(context).onBackground),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(hintText: hint, border: InputBorder.none),
      ),
    );
  }
}
