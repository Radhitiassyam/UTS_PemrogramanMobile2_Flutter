import 'package:flutter/material.dart';

/// Judul tiap bagian (Kontak, Hobi, Skill) agar tampilannya seragam.
class SectionTitle extends StatelessWidget {
  final String judul;
  final IconData ikon;

  const SectionTitle({super.key, required this.judul, required this.ikon});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: skema.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(ikon, size: 16, color: skema.primary),
          ),
          const SizedBox(width: 10),
          Text(
            judul,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
