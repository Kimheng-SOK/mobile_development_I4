import 'package:flutter/material.dart';
import 'package:flutter_layout_nav_lab/lab4_ex2.dart';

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
      // home: const Lab4Ex1(),
      home: const Lab4Ex2(),
    );
  }
}
