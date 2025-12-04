// lib/ui/screens/history_screen.dart
import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: tampilkan daftar hasil analisis yang pernah disimpan
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          "Riwayat analisis akan muncul di sini.\n"
          "Fitur ini bisa diisi nanti dengan penyimpanan lokal.",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
