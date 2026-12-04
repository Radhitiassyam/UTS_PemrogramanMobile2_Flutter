import 'package:flutter/material.dart';

import '../models/profile.dart';

/// Badge kecil yang menampilkan status mahasiswa (enum).
/// Bisa ditekan untuk mengganti status.
class StatusBadge extends StatelessWidget {
  final StatusMahasiswa status;
  final VoidCallback? onTap;

  const StatusBadge({super.key, required this.status, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: status.warna.withValues(alpha: 0.15),
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, size: 10, color: status.warna),
              const SizedBox(width: 6),
              Text(
                'Mahasiswa ${status.label}',
                style: TextStyle(
                  color: status.warna,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
