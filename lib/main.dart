// lib/main.dart
import 'package:flutter/material.dart';
import 'package:bri_bank/home_screen.dart'; // Impor HomeScreen Anda

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan label DEBUG
      title: 'BRImo UI Replica',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(), // Mengarahkan langsung ke HomeScreen
    );
  }
}