/// Service untuk menangani penyimpanan data

import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/shopping_item.dart';

class StorageService {
  // Key untuk menyimpan data
  static const String _itemsKey = 'shopping_items';

  // Singleton pattern
  static final StorageService _instance = StorageService._internal();

  factory StorageService() => _instance;

  StorageService._internal();

  /// Save items ke SharedPreferences
  /// Parameter: List<ShoppingItem> items - list yang akan disimpan
  /// Return: Future<bool> - true jika berhasil, false jika gagal
  Future<bool> saveItems(List<ShoppingItem> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Konversi List<ShoppingItem> ke List<Map>
      List<Map<String, dynamic>> itemsJson =
      items.map((item) => item.toJson()).toList();

      // Konversi ke JSON string
      String itemsString = jsonEncode(itemsJson);

      // Simpan ke SharedPreferences
      return await prefs.setString(_itemsKey, itemsString);
    } catch (e) {
      print('Error saving items: $e');
      return false;
    }
  }

  /// Load items dari SharedPreferences
  /// Return: Future<List<ShoppingItem>> - list item yang tersimpan
  Future<List<ShoppingItem>> loadItems() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Ambil JSON string dari SharedPreferences
      String? itemsString = prefs.getString(_itemsKey);

      // Jika tidak ada data, return list kosong
      if (itemsString == null || itemsString.isEmpty) {
        return [];
      }

      // Decode JSON string ke List<dynamic>
      List<dynamic> itemsJson = jsonDecode(itemsString);

      // Konversi List<dynamic> ke List<ShoppingItem>
      List<ShoppingItem> items = itemsJson
          .map((json) => ShoppingItem.fromJson(json as Map<String, dynamic>))
          .toList();

      return items;
    } catch (e) {
      print('Error loading items: $e');
      return [];
    }
  }

  /// Clear semua items dari SharedPreferences
  /// Return: Future<bool> - true jika berhasil
  Future<bool> clearItems() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_itemsKey);
    } catch (e) {
      print('Error clearing items: $e');
      return false;
    }
  }

  /// Check apakah ada data items tersimpan
  /// Return: Future<bool> - true jika ada data
  Future<bool> hasItems() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.containsKey(_itemsKey);
    } catch (e) {
      print('Error checking items: $e');
      return false;
    }
  }

  /// Get jumlah items yang tersimpan
  /// Return: Future<int> - jumlah items
  Future<int> getItemsCount() async {
    try {
      List<ShoppingItem> items = await loadItems();
      return items.length;
    } catch (e) {
      print('Error getting items count: $e');
      return 0;
    }
  }
}