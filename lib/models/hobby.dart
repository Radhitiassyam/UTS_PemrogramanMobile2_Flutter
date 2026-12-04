import 'package:flutter/widgets.dart';

/// Model satu hobi beserta ikon dan keterangannya.
class Hobby {
  final String nama;
  final IconData ikon;
  final String keterangan;

  const Hobby({
    required this.nama,
    required this.ikon,
    required this.keterangan,
  });
}
