/// Kategori dan Extension untuk Item
/// File: lib/constants/categories.dart

import 'package:flutter/material.dart';

/// Enum untuk kategori item
enum ItemCategory { makanan, minuman, elektronik, pakaian, lainnya }

/// Extension untuk ItemCategory
extension CategoryExtension on ItemCategory {
  /// Nama kategori yang ditampilkan
  String get displayName {
    switch (this) {
      case ItemCategory.makanan:
        return 'Makanan';
      case ItemCategory.minuman:
        return 'Minuman';
      case ItemCategory.elektronik:
        return 'Elektronik';
      case ItemCategory.pakaian:
        return 'Pakaian';
      case ItemCategory.lainnya:
        return 'Lainnya';
    }
  }

  /// Icon emoji untuk kategori
  String get icon {
    switch (this) {
      case ItemCategory.makanan:
        return '🍕';
      case ItemCategory.minuman:
        return '🥤';
      case ItemCategory.elektronik:
        return '🔌';
      case ItemCategory.pakaian:
        return '👕';
      case ItemCategory.lainnya:
        return '📦';
    }
  }

  /// Warna untuk kategori
  Color get color {
    switch (this) {
      case ItemCategory.makanan:
        return Colors.orange;
      case ItemCategory.minuman:
        return Colors.blue;
      case ItemCategory.elektronik:
        return Colors.red;
      case ItemCategory.pakaian:
        return Colors.purple;
      case ItemCategory.lainnya:
        return Colors.grey;
    }
  }

  /// Konversi dari String ke ItemCategory
  static ItemCategory fromString(String value) {
    return ItemCategory.values.firstWhere(
          (e) => e.toString().split('.').last == value,
      orElse: () => ItemCategory.lainnya,
    );
  }

  /// Konversi ke String singkat
  String toShortString() => toString().split('.').last;
}

/// Daftar semua kategori untuk dropdown
class CategoryList {
  static const List<String> all = [
    'Makanan',
    'Minuman',
    'Elektronik',
    'Pakaian',
    'Lainnya',
  ];
}