import 'package:flutter/material.dart';

/// Registration screen for new user signup
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Register Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Registration UI will be implemented in future tasks'),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                // Navigation will be handled by go_router
              },
              child: const Text('Go to Login'),
            ),
          ],
        ),
      ),
    );
  }
}
