// lib/ui/screens/home_screen.dart
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/analysis_result.dart';
import '../../services/hoax_api_service.dart';
import '../widgets/primary_button.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _inputController = TextEditingController();
  bool _isLoading = false;

  Future<void> _analyze() async {
    final text = _inputController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Teks atau tautan belum diisi')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final api = context.read<HoaxApiService>();
      final AnalysisResult result = await api.analyzeTextOrUrl(text);

      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(result: result),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi kesalahan: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _pickFile() async {
    // Template: untuk PDF / gambar nanti kirim ke endpoint lain
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any,
    );

    if (result != null) {
      final file = result.files.first;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('File dipilih: ${file.name} (belum dianalisis)')),
      );

      // TODO: kirim file ke backend (gambar/video/PDF)
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              "Deteksi Hoaks Daring",
              style: theme.textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              "Bantu orang tua memeriksa kebenaran berita secara mudah.",
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text(
              "Tempelkan teks atau tautan berita:",
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _inputController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Contoh: https://... atau teks pesan WhatsApp",
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                filled: true,
              ),
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: "Periksa Sekarang",
              isLoading: _isLoading,
              onPressed: _analyze,
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _pickFile,
              icon: const Icon(Icons.upload_file),
              label: const Text("Unggah Gambar / PDF (opsional)"),
            ),
            const SizedBox(height: 24),
            Card(
              color: Colors.blue.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  "Tips: Jika ragu, jangan langsung meneruskan pesan. "
                  "Periksa dulu sumber berita dan hindari judul yang terlalu provokatif.",
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
