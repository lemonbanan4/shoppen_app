import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/login_screen.dart';



// Global notifier to manage theme state
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);
// Global notifier for cart items
final ValueNotifier<List<Map<String, dynamic>>> cartItemsNotifier = ValueNotifier([]);

void main () async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isDark = prefs.getBool('isDarkMode') ?? false;
  themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;

  // Load saved cart items
  final cartString = prefs.getString('cartItems');
  if (cartString != null) {
    cartItemsNotifier.value = List<Map<String, dynamic>>.from(jsonDecode(cartString));
  }

  // Listen to changes and save cart items
  cartItemsNotifier.addListener(() {
    prefs.setString('cartItems', jsonEncode(cartItemsNotifier.value));
  });

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'My Super App',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          // Define the dark theme
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange, brightness: Brightness.dark),
            useMaterial3: true,
          ),
          themeMode: currentMode, // Use the value from the notifier
          home: const LoginScreen(),
        );
      },
    );
  }
}