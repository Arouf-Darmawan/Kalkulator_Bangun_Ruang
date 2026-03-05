import 'package:flutter/material.dart';
import 'rumus/hitung_kubus.dart';
import 'rumus/hitung_tabung.dart';
import 'rumus/hitung_kerucut.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text(
          'Kalkulator Bangun Ruang',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF1A237E),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const Icon(Icons.functions, size: 64, color: Colors.white70),
                  const SizedBox(height: 12),
                  const Text(
                    'Pilih Bangun Ruang',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Hitung volume & luas permukaan\nbangun ruang dengan mudah',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Cards
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildCard(
                    context,
                    title: 'Kubus',
                    subtitle: 'Volume & Luas Permukaan',
                    icon: Icons.crop_square,
                    color: const Color(0xFF3F51B5),
                    rumus: 'V = s³     |     L = 6s²',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const HitungKubus()),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildCard(
                    context,
                    title: 'Tabung',
                    subtitle: 'Volume & Luas Permukaan',
                    icon: Icons.panorama_vertical,
                    color: const Color(0xFF009688),
                    rumus: 'V = πr²t     |     L = 2πr(r+t)',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const HitungTabung()),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildCard(
                    context,
                    title: 'Kerucut',
                    subtitle: 'Volume & Luas Permukaan',
                    icon: Icons.change_history,
                    color: const Color(0xFFE53935),
                    rumus: 'V = ⅓πr²t     |     L = πr(r+s)',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const HitungKerucut()),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Info footer
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.grey.shade500, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Semua perhitungan menggunakan nilai π ≈ 3.14159265',
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String rumus,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Accent bar kiri
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: Container(width: 6, color: color),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: color, size: 36),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                          Text(
                            subtitle,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              rumus,
                              style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, color: Colors.grey.shade400, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}