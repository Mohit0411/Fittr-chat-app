import 'package:flutter/material.dart';

/// Login screen for user authentication
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Login Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Authentication UI will be implemented in future tasks'),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                // Navigation will be handled by go_router
              },
              child: const Text('Go to Register'),
            ),
          ],
        ),
      ),
    );
  }
}
