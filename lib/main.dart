import 'package:flutter/material.dart';
import 'package:week2_project/screens/dashboard_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/product_card_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week 2 Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 11, 155, 52),
        ),
      ),
      // home: const HomeScreen(),
      // home: const ProfileScreen(),
      // home: const ProductCardScreen(),
      home: const DashboardScreen(), // Set the initial screen to HomeScreen
    );
  }
}
