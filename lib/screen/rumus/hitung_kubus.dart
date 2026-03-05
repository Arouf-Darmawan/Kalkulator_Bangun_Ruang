import 'package:flutter/material.dart';
import '../../model/geometri.dart';

class HitungKubus extends StatefulWidget {
  const HitungKubus({super.key});

  @override
  State<HitungKubus> createState() => _HitungKubusState();
}

class _HitungKubusState extends State<HitungKubus> {
  final TextEditingController _sisiController = TextEditingController();
  double? _volume;
  double? _luasPermukaan;
  String _errorText = '';

  void _hitung() {
    setState(() {
      _errorText = '';
      _volume = null;
      _luasPermukaan = null;
    });

    final String input = _sisiController.text.trim();
    if (input.isEmpty) {
      setState(() => _errorText = 'Masukkan nilai sisi terlebih dahulu');
      return;
    }

    final double? sisi = double.tryParse(input);
    if (sisi == null || sisi <= 0) {
      setState(() => _errorText = 'Masukkan angka yang valid dan lebih dari 0');
      return;
    }

    setState(() {
      _volume = Geometri.volumeKubus(sisi);
      _luasPermukaan = Geometri.luasPermukaanKubus(sisi);
    });
  }

  void _reset() {
    setState(() {
      _sisiController.clear();
      _volume = null;
      _luasPermukaan = null;
      _errorText = '';
    });
  }

  @override
  void dispose() {
    _sisiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Kalkulator Kubus',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF3F51B5),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ilustrasi Kubus
            Center(
              child: Container(
                margin: const EdgeInsets.only(bottom: 24),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(Icons.crop_square, size: 80, color: const Color(0xFF3F51B5)),
                    const SizedBox(height: 8),
                    const Text(
                      'Kubus',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3F51B5),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'V = s³     L = 6s²',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

            // Input
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Masukkan Data',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _sisiController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Panjang Sisi (s)',
                        hintText: 'Contoh: 5',
                        suffixText: 'cm',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        prefixIcon: const Icon(Icons.straighten, color: Color(0xFF3F51B5)),
                        errorText: _errorText.isNotEmpty ? _errorText : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Tombol
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _hitung,
                    icon: const Icon(Icons.calculate, color: Colors.white),
                    label: const Text('Hitung', style: TextStyle(color: Colors.white, fontSize: 16)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3F51B5),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh, color: Color(0xFF3F51B5)),
                    label: const Text('Reset', style: TextStyle(color: Color(0xFF3F51B5), fontSize: 16)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: Color(0xFF3F51B5)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Hasil
            if (_volume != null && _luasPermukaan != null) ...[
              Card(
                elevation: 3,
                color: const Color(0xFF3F51B5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        'Hasil Perhitungan',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(color: Colors.white54, height: 24),
                      _hasilItem('Volume', _volume!, 'cm³'),
                      const SizedBox(height: 12),
                      _hasilItem('Luas Permukaan', _luasPermukaan!, 'cm²'),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _hasilItem(String label, double value, String satuan) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          Text(
            '${value.toStringAsFixed(2)} $satuan',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}