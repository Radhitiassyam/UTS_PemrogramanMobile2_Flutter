import 'package:flutter/material.dart';

import '../models/skill.dart';

/// Satu baris skill: nama, kategori, level, dan progress bar.
class SkillItem extends StatelessWidget {
  final Skill skill;

  const SkillItem({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      color: skema.surface,
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        skill.nama,
                        style: teks.bodyLarge
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        skill.kategori.label,
                        style: teks.bodySmall
                            ?.copyWith(color: skema.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${skill.level}%',
                  style: teks.titleMedium?.copyWith(
                    color: skema.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: skill.persen,
                minHeight: 8,
                backgroundColor: skema.primary.withValues(alpha: 0.12),
                valueColor: AlwaysStoppedAnimation(skema.secondary),
              ),
            ),
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                skill.levelLabel,
                style: teks.labelSmall?.copyWith(color: skema.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
