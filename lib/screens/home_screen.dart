import 'package:flutter/material.dart';
import 'product_list_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Base'),
        backgroundColor: const Color.fromARGB(255, 168, 6, 6),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome to My Super App\nThis is the home screen!', style: TextStyle(fontSize: 24, color: Color.fromARGB (255, 168, 6, 6), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic),
             textAlign: TextAlign.center),
            const SizedBox(height: 36), // Adds some space between the text and the button
            const Icon(Icons.rocket_launch, size: 100, color: Color.fromARGB(255, 168, 6, 6)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProductListScreen()),
                );
              },
              child: const Text('Go to Products', style: TextStyle(fontSize: 14, color: Color.fromARGB (255, 168, 6, 6))),
            ),
          ],
        ),
      ),
    );
  }
}