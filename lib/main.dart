import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CatCollectionApp());
}

class CatCollectionApp extends StatelessWidget {
  const CatCollectionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cat Collection',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.orange,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      home: const HomeScreen(),
    );
  }
}
