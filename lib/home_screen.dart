// lib/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'style_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.backgroundGray,
        body: SingleChildScrollView(
          child: Column(
            children: [
              _buildBlueHeader(),
              
              // Widget Kotak Menu Utama dipanggil di sini dengan efek naik ke atas
              Transform.translate(
                offset: const Offset(0, -20),
                child: _buildMainMenu(),
              ),
              
              // Ruang kosong untuk Tahap 4 nanti
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET HEADER DARI TAHAP 2 ---
  Widget _buildBlueHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 60), // Bottom diperbesar agar kotak putih bisa menimpa
      decoration: const BoxDecoration(
        color: AppColors.primaryBlueBrimo,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Column(
                children: const [
                  Text('BRI', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  Text('mo', style: TextStyle(color: AppColors.accentOrange, fontSize: 16, fontWeight: FontWeight.w500, height: 0.8)),
                ],
              ),
              const Spacer(),
              Stack(
                children: [
                  const Icon(Icons.notifications_none, color: Colors.white, size: 28),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(color: AppColors.accentOrange, shape: BoxShape.circle),
                      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                      child: const Text('2', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Saldo Rekening Utama', style: TextStyle(color: Colors.white, fontSize: 14)),
                  const SizedBox(height: 5),
                  Row(
                    children: const [
                      Text('Rp ', style: TextStyle(color: Colors.white, fontSize: 14)),
                      Text('27.079.270,00', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      SizedBox(width: 8),
                      Icon(Icons.visibility_off_outlined, color: Colors.white70, size: 18),
                    ],
                  ),
                ],
              ),
              OutlinedButton(
               onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white, width: 1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('Rekening Lain', style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 25),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primaryDarkBlue,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 100,
                      height: 100,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CircularProgressIndicator(
                            value: 0.0,
                            strokeWidth: 8,
                            backgroundColor: Colors.white.withOpacity(0.2),
                          ),
                          Align(
                            alignment: Alignment.topCenter,
                            child: Container(width: 12, height: 12, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text('0%', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                              Text('Pengeluaran', style: TextStyle(color: Colors.white, fontSize: 10)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 30),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Total Pemasukan', style: TextStyle(color: Colors.white70, fontSize: 12)),
                        SizedBox(height: 2),
                        Text('Rp0', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                        SizedBox(height: 12),
                        Text('Total Pengeluaran', style: TextStyle(color: Colors.white70, fontSize: 12)),
                        SizedBox(height: 2),
                        Text('Rp0', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                        SizedBox(height: 12),
                        Text('Selisih', style: TextStyle(color: Colors.white70, fontSize: 12)),
                        SizedBox(height: 2),
                        Text('Rp0', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: -15,
                right: 20,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(color: AppColors.accentOrange, shape: BoxShape.circle),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- WIDGET BARU TAHAP 3 ---
  Widget _buildMainMenu() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Baris Ikon Pertama
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMenuIcon(Icons.phone_android, 'Pulsa/Data', AppColors.iconBgOrange, AppColors.accentOrange),
              _buildMenuIcon(Icons.compare_arrows, 'Transfer', AppColors.iconBgBlue, AppColors.primaryBlueBrimo),
              _buildMenuIcon(Icons.account_balance_wallet, 'Dompet\nDigital', AppColors.iconBgBlue, AppColors.primaryBlueBrimo),
              _buildMenuIcon(Icons.credit_card, 'BRIZZI', AppColors.iconBgBlue, AppColors.primaryBlueBrimo),
            ],
          ),
          const SizedBox(height: 20),
          // Baris Ikon Kedua
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMenuIcon(Icons.atm, 'Tarik Tunai', AppColors.iconBgBlue, AppColors.primaryBlueBrimo),
              _buildMenuIcon(Icons.receipt_long, 'BRIVA', AppColors.iconBgBlue, AppColors.primaryBlueBrimo),
              _buildMenuIcon(Icons.flash_on, 'Listrik', AppColors.iconBgBlue, AppColors.primaryBlueBrimo),
              _buildMenuIcon(Icons.more_horiz, 'Lainnya', Colors.grey[200]!, Colors.grey[600]!),
            ],
          ),
        ],
      ),
    );
  }

  // Template Ikon Menu
  Widget _buildMenuIcon(IconData icon, String label, Color bgColor, Color iconColor) {
    return SizedBox(
      width: 70,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12, 
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}