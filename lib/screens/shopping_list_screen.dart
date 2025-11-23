/// Screen utama Shopping List
/// File: lib/screens/shopping_list_screen.dart

import 'package:flutter/material.dart';
import '../models/shopping_item.dart';
import '../services/storage_service.dart';
import '../widgets/shopping_item_card.dart';
import '../widgets/item_dialog.dart';
import '../widgets/filter_chips.dart';
import '../widgets/empty_state.dart';
import '../constants/categories.dart';
import '../utils/date_formatter.dart';

class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({Key? key}) : super(key: key);

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  // List untuk menyimpan semua items
  List<ShoppingItem> _items = [];

  // Filter yang sedang aktif
  ShoppingFilter _currentFilter = ShoppingFilter.semua;

  // Loading state
  bool _isLoading = true;

  // Instance dari StorageService
  final StorageService _storageService = StorageService();

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  /// Load items dari storage saat aplikasi dibuka
  Future<void> _loadItems() async {
    setState(() => _isLoading = true);

    try {
      final items = await _storageService.loadItems();
      setState(() {
        _items = items;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      _showMessage('Error loading items: $e');
    }
  }

  /// Save items ke storage
  Future<void> _saveItems() async {
    final success = await _storageService.saveItems(_items);
    if (!success) {
      _showMessage('Error saving items');
    }
  }

  /// Tambah item baru
  void _addItem(String name, int quantity, String category) {
    final newItem = ShoppingItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      quantity: quantity,
      category: category,
      createdAt: DateTime.now(),
    );

    setState(() {
      _items.add(newItem);
    });

    _saveItems();
    _showMessage('Item berhasil ditambahkan');
  }

  /// Toggle status dibeli/belum dibeli
  void _togglePurchaseStatus(int index) {
    setState(() {
      _items[index].isPurchased = !_items[index].isPurchased;
    });
    _saveItems();
  }

  /// Update item
  void _updateItem(int index, String name, int quantity, String category) {
    setState(() {
      _items[index].name = name;
      _items[index].quantity = quantity;
      _items[index].category = category;
    });
    _saveItems();
    _showMessage('Item berhasil diperbarui');
  }

  /// Hapus item dengan fitur undo
  void _deleteItem(int index) {
    final deletedItem = _items[index];

    setState(() {
      _items.removeAt(index);
    });

    _saveItems();

    // Tampilkan SnackBar dengan opsi UNDO
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Item "${deletedItem.name}" dihapus'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            setState(() {
              _items.insert(index, deletedItem);
            });
            _saveItems();
          },
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }

  /// Filter items berdasarkan status
  List<ShoppingItem> _getFilteredItems() {
    switch (_currentFilter) {
      case ShoppingFilter.dibeli:
        return _items.where((item) => item.isPurchased).toList();
      case ShoppingFilter.belumDibeli:
        return _items.where((item) => !item.isPurchased).toList();
      case ShoppingFilter.semua:
      default:
        return _items;
    }
  }

  /// Get statistik items
  Map<String, dynamic> _getStatistics() {
    final totalItems = _items.length;
    final dibeli = _items.where((item) => item.isPurchased).length;
    final belumDibeli = totalItems - dibeli;

    // Hitung per kategori
    Map<String, int> categoryCount = {};
    for (var item in _items) {
      categoryCount[item.category] = (categoryCount[item.category] ?? 0) + 1;
    }

    return {
      'total': totalItems,
      'dibeli': dibeli,
      'belumDibeli': belumDibeli,
      'categoryCount': categoryCount,
    };
  }

  /// Show message menggunakan SnackBar
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  /// Show dialog konfirmasi hapus
  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Hapus Item'),
        content: Text('Yakin ingin menghapus "${_items[index].name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteItem(index);
            },
            child: Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  /// Show dialog statistik
  void _showStatisticsDialog() {
    final stats = _getStatistics();
    final categoryCount = stats['categoryCount'] as Map<String, int>;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Statistik Belanja'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Total items
              Text(
                'Total Item: ${stats['total']}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12),

              // Dibeli
              Text(
                'Sudah Dibeli: ${stats['dibeli']}',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),

              // Belum dibeli
              Text(
                'Belum Dibeli: ${stats['belumDibeli']}',
                style: TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Divider(),

              // Per kategori
              Text(
                'Per Kategori:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              ...categoryCount.entries.map((e) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Text(e.key),
                      Spacer(),
                      Container(
                        padding:
                        EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text('${e.value}'),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  /// Show dialog tambah/edit item
  void _showItemDialog({int? index}) {
    final isEdit = index != null;

    showDialog(
      context: context,
      builder: (context) => ItemDialog(
        item: isEdit ? _items[index] : null,
        onSave: (name, quantity, category) {
          if (isEdit) {
            _updateItem(index, name, quantity, category);
          } else {
            _addItem(name, quantity, category);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = _getFilteredItems();
    final stats = _getStatistics();

    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping List'),
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline),
            onPressed: _showStatisticsDialog,
            tooltip: 'Statistik',
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips
          FilterChips(
            currentFilter: _currentFilter,
            onFilterChanged: (filter) {
              setState(() => _currentFilter = filter);
            },
            totalItems: _items.length,
            purchasedItems: stats['dibeli'],
            unpurchasedItems: stats['belumDibeli'],
          ),
          Divider(height: 1),

          // Shopping List atau Empty State
          Expanded(
            child: _buildListView(filteredItems),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showItemDialog(),
        child: Icon(Icons.add_shopping_cart),
        tooltip: 'Tambah Item',
      ),
    );
  }

  /// Build list view atau empty state
  Widget _buildListView(List<ShoppingItem> filteredItems) {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    if (filteredItems.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      itemCount: filteredItems.length,
      padding: EdgeInsets.all(8),
      itemBuilder: (context, index) {
        final item = filteredItems[index];
        final originalIndex = _items.indexOf(item);

        return ShoppingItemCard(
          item: item,
          onToggle: () => _togglePurchaseStatus(originalIndex),
          onEdit: () => _showItemDialog(index: originalIndex),
          onDelete: () => _showDeleteDialog(originalIndex),
        );
      },
    );
  }

  /// Build empty state
  Widget _buildEmptyState() {
    String message;
    IconData icon;
    String? hint;

    switch (_currentFilter) {
      case ShoppingFilter.dibeli:
        message = 'Belum ada item yang dibeli';
        icon = Icons.check_circle_outline;
        break;
      case ShoppingFilter.belumDibeli:
        message = 'Semua item sudah dibeli!';
        icon = Icons.celebration;
        break;
      case ShoppingFilter.semua:
      default:
        message = 'Belum ada item';
        icon = Icons.shopping_cart_outlined;
        hint = 'Tap tombol + untuk menambah item';
    }

    return EmptyState(
      message: message,
      icon: icon,
      hint: hint,
    );
  }
}