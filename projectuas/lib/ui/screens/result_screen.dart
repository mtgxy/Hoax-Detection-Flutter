// lib/ui/screens/result_screen.dart
import 'package:flutter/material.dart';
import '../../models/analysis_result.dart';
import '../widgets/explanation_tile.dart';
import '../widgets/risk_indicator.dart';

class ResultScreen extends StatelessWidget {
  final AnalysisResult result;

  const ResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hasil Analisis"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              "Ringkasan Konten",
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(result.inputSummary),
            const SizedBox(height: 16),
            RiskIndicator(riskScore: result.riskScore),
            const SizedBox(height: 16),
            Text(
              result.verdict,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ExplanationTile(
              title: "Analisis Sumber",
              description: result.sourceAnalysis,
            ),
            ExplanationTile(
              title: "Analisis Isi & Retorika",
              description: result.contentAnalysis,
            ),
            ExplanationTile(
              title: "Ringkasan Verifikasi Fakta",
              description: result.factCheckingSummary,
            ),
            const SizedBox(height: 24),
            Text(
              "Dibuat pada: ${result.createdAt}",
              style:
                  theme.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
