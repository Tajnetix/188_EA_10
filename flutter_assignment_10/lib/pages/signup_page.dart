import 'package:flutter/material.dart';
import '../widgets/background_sheet.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF6C3BD1);

    OutlineInputBorder outline(Color c) => OutlineInputBorder(
          borderSide: BorderSide(color: c, width: 1),
          borderRadius: BorderRadius.circular(10),
        );

    return BackgroundSheet(
      showBack: true,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Get Started',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: purple),
              ),
            ),
            const SizedBox(height: 20),

            // Email
            TextField(
              decoration: InputDecoration(
                hintText: 'Email',
                enabledBorder: outline(Colors.grey.shade300),
                focusedBorder: outline(purple),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),
            const SizedBox(height: 14),

            // Password
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Password',
                enabledBorder: outline(Colors.grey.shade300),
                focusedBorder: outline(purple),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),
            const SizedBox(height: 14),

            // Confirm Password
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Confirm Password',
                enabledBorder: outline(Colors.grey.shade300),
                focusedBorder: outline(purple),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),
            const SizedBox(height: 24),

            SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: purple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: const Text('Sign Up', style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account? ', style: TextStyle(color: Colors.grey.shade600)),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/signin'),
                  child: const Text('Sign In', style: TextStyle(color: purple, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
