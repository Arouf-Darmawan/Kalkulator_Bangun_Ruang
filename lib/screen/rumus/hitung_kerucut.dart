import 'package:flutter/material.dart';
import '../../model/geometri.dart';

class HitungKerucut extends StatefulWidget {
  const HitungKerucut({super.key});

  @override
  State<HitungKerucut> createState() => _HitungKerucutState();
}

class _HitungKerucutState extends State<HitungKerucut> {
  final TextEditingController _jariJariController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  double? _volume;
  double? _luasPermukaan;
  double? _garisLukis;
  String _errorText = '';

  void _hitung() {
    setState(() {
      _errorText = '';
      _volume = null;
      _luasPermukaan = null;
      _garisLukis = null;
    });

    final String inputR = _jariJariController.text.trim();
    final String inputT = _tinggiController.text.trim();

    if (inputR.isEmpty || inputT.isEmpty) {
      setState(() => _errorText = 'Semua field harus diisi');
      return;
    }

    final double? r = double.tryParse(inputR);
    final double? t = double.tryParse(inputT);

    if (r == null || r <= 0 || t == null || t <= 0) {
      setState(() => _errorText = 'Masukkan angka yang valid dan lebih dari 0');
      return;
    }

    setState(() {
      _volume = Geometri.volumeKerucut(r, t);
      _luasPermukaan = Geometri.luasPermukaanKerucut(r, t);
      _garisLukis = Geometri.garisKerucut(r, t);
    });
  }

  void _reset() {
    setState(() {
      _jariJariController.clear();
      _tinggiController.clear();
      _volume = null;
      _luasPermukaan = null;
      _garisLukis = null;
      _errorText = '';
    });
  }

  @override
  void dispose() {
    _jariJariController.dispose();
    _tinggiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Kalkulator Kerucut',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFFE53935),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ilustrasi Kerucut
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
                    Icon(Icons.change_history, size: 80, color: const Color(0xFFE53935)),
                    const SizedBox(height: 8),
                    const Text(
                      'Kerucut',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE53935),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'V = ⅓πr²t     L = πr(r+s)',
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
                      controller: _jariJariController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Jari-Jari (r)',
                        hintText: 'Contoh: 7',
                        suffixText: 'cm',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        prefixIcon: const Icon(Icons.radio_button_unchecked, color: Color(0xFFE53935)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _tinggiController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Tinggi (t)',
                        hintText: 'Contoh: 12',
                        suffixText: 'cm',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        prefixIcon: const Icon(Icons.height, color: Color(0xFFE53935)),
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
                      backgroundColor: const Color(0xFFE53935),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh, color: Color(0xFFE53935)),
                    label: const Text('Reset', style: TextStyle(color: Color(0xFFE53935), fontSize: 16)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: Color(0xFFE53935)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Hasil
            if (_volume != null && _luasPermukaan != null && _garisLukis != null) ...[
              Card(
                elevation: 3,
                color: const Color(0xFFE53935),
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
                      _hasilItem('Garis Lukis (s)', _garisLukis!, 'cm'),
                      const SizedBox(height: 12),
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