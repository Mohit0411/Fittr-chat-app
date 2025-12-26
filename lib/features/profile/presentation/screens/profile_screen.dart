import 'package:flutter/material.dart';

/// User profile screen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.account_circle,
              size: 100,
              color: Colors.grey,
            ),
            const SizedBox(height: 24),
            const Text(
              'User Profile',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Profile UI will be implemented in future tasks'),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                // Logout functionality will be implemented later
              },
              child: const Text('Logout (Coming Soon)'),
            ),
          ],
        ),
      ),
    );
  }
}
