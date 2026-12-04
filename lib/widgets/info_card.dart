import 'package:flutter/material.dart';

/// Kartu informasi (Card + ListTile) untuk data kontak.
class InfoCard extends StatelessWidget {
  final IconData ikon;
  final String label;
  final String nilai;
  final VoidCallback? onTap;

  const InfoCard({
    super.key,
    required this.ikon,
    required this.label,
    required this.nilai,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      color: skema.surface,
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: skema.primary.withValues(alpha: 0.12),
          child: Icon(ikon, size: 18, color: skema.primary),
        ),
        title: Text(
          label,
          style: TextStyle(fontSize: 12, color: skema.onSurfaceVariant),
        ),
        subtitle: Text(
          nilai,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: skema.onSurface,
          ),
        ),
        trailing: Icon(Icons.copy_rounded, size: 18, color: skema.outline),
      ),
    );
  }
}
