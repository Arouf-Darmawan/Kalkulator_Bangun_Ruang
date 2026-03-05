import 'dart:math';

class Geometri {
  // ===================== KUBUS =====================
  static double volumeKubus(double sisi) {
    return sisi * sisi * sisi;
  }

  static double luasPermukaanKubus(double sisi) {
    return 6 * sisi * sisi;
  }

  // ===================== TABUNG =====================
  static double volumeTabung(double jariJari, double tinggi) {
    return pi * jariJari * jariJari * tinggi;
  }

  static double luasPermukaanTabung(double jariJari, double tinggi) {
    return 2 * pi * jariJari * (jariJari + tinggi);
  }

  // ===================== KERUCUT =====================
  static double volumeKerucut(double jariJari, double tinggi) {
    return (1 / 3) * pi * jariJari * jariJari * tinggi;
  }

  static double luasPermukaanKerucut(double jariJari, double tinggi) {
    double garis = sqrt((jariJari * jariJari) + (tinggi * tinggi));
    return pi * jariJari * (jariJari + garis);
  }

  static double garisKerucut(double jariJari, double tinggi) {
    return sqrt((jariJari * jariJari) + (tinggi * tinggi));
  }
}