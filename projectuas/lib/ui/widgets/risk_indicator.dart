// lib/ui/widgets/risk_indicator.dart
import 'package:flutter/material.dart';

class RiskIndicator extends StatelessWidget {
  final double riskScore; // 0 - 1

  const RiskIndicator({super.key, required this.riskScore});

  Color get color {
    if (riskScore > 0.7) return Colors.red;
    if (riskScore > 0.4) return Colors.orange;
    return Colors.green;
  }

  String get label {
    if (riskScore > 0.7) return "Tinggi";
    if (riskScore > 0.4) return "Sedang";
    return "Rendah";
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "Tingkat Risiko: ",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Chip(
          label: Text(label,
              style: const TextStyle(color: Colors.white, fontSize: 13)),
          backgroundColor: color,
        ),
        const SizedBox(width: 8),
        Text("(${(riskScore * 100).toStringAsFixed(0)}%)"),
      ],
    );
  }
}
