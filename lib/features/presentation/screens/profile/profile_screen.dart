import 'package:flutter/material.dart';
import 'package:news_app/core/extentions/firebase_analytics.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Profile"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await context.logEvent(
                  'test_button_pressed',
                  parameters: {
                    'screen': 'profile',
                    'timestamp': DateTime.now().millisecondsSinceEpoch,
                  },
                );
                ScaffoldMessenger.of(
                  // ignore: use_build_context_synchronously
                  context,
                ).showSnackBar(const SnackBar(content: Text('Event logged!')));
              },
              child: const Text('Test Analytics'),
            ),
          ],
        ),
      ),
    );
  }
}
