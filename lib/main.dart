import 'package:flutter/material.dart';
import 'screens/loading_screen.dart'; // Folder ka naam 'screens' rakha hai

void main() {
  runApp(const DigitalFarmerApp());
}

class DigitalFarmerApp extends StatelessWidget {
  const DigitalFarmerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital Farmer Avatar',
      theme: ThemeData(
        primaryColor: Colors.green,
        useMaterial3: true,
      ),
      home: const LoadingScreen(),
    );
  }
}