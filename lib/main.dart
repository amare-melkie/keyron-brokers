import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BrokerApp());
}

class BrokerApp extends StatelessWidget {
  const BrokerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Keyron Brokers',
      theme: ThemeData(
        // This is the deep red background color from your design
        scaffoldBackgroundColor: const Color(0xFF800020),
        fontFamily: 'Georgia', 
      ),
      // We tell the app to open the HomeScreen first
      home: const HomeScreen(),
    );
  }
}
