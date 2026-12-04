import 'package:flutter/material.dart';

import '../models/hobby.dart';

/// Kotak hobi untuk GridView: ikon di atas, nama di bawah.
class HobbyItem extends StatelessWidget {
  final Hobby hobi;
  final VoidCallback? onTap;

  const HobbyItem({super.key, required this.hobi, this.onTap});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Material(
      color: skema.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: skema.secondary.withValues(alpha: 0.18),
                shape: BoxShape.circle,
              ),
              child: Icon(hobi.ikon, size: 22, color: skema.secondary),
            ),
            const SizedBox(height: 8),
            Text(
              hobi.nama,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
