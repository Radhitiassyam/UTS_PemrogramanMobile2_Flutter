import 'package:flutter/material.dart';

/// Angka ringkasan kecil (jumlah hobi, jumlah skill, rata-rata skill).
class StatItem extends StatelessWidget {
  final String nilai;
  final String label;

  const StatItem({super.key, required this.nilai, required this.label});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Expanded(
      child: Column(
        children: [
          Text(
            nilai,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: skema.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: skema.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
