// lib/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Untuk AnnotatedRegion
import 'style_colors.dart'; // Impor warna baru

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Trik untuk status bar biru (AnnotatedRegion)
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: AppColors.primaryDarkBlue,
      ),
      child: Scaffold(
        backgroundColor: AppColors.backgroundGray, // Warna background baru
        body: const Center(
          child: Text(
            'Tahap 1: Kerangka Dasar BRImo',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}