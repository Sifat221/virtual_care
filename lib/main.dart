import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const VirtualCareApp());
}

class VirtualCareApp extends StatelessWidget {
  const VirtualCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Virtual Care",
      theme: ThemeData(
        fontFamily: 'Poppins',
      ),
      home: const HomeScreen(),
    );
  }
}