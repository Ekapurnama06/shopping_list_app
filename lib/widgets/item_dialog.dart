/// Widget dialog untuk tambah atau edit item

import 'package:flutter/material.dart';
import '../models/shopping_item.dart';
import '../constants/categories.dart';

class ItemDialog extends StatefulWidget {
  final ShoppingItem? item; // null = mode tambah, ada value = mode edit
  final Function(String name, int quantity, String category) onSave;

  const ItemDialog({
    Key? key,
    this.item,
    required this.onSave,
  }) : super(key: key);

  @override
  State<ItemDialog> createState() => _ItemDialogState();
}

class _ItemDialogState extends State<ItemDialog> {
  late TextEditingController _nameController;
  late TextEditingController _quantityController;
  late String _selectedCategory;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    // Jika mode edit, isi controller dengan data lama
    _nameController = TextEditingController(
      text: widget.item?.name ?? '',
    );

    _quantityController = TextEditingController(
      text: widget.item?.quantity.toString() ?? '1',
    );

    _selectedCategory = widget.item?.category ?? 'Makanan';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  /// Validasi dan simpan item
  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      final quantity = int.tryParse(_quantityController.text) ?? 1;
      widget.onSave(
        _nameController.text.trim(),
        quantity,
        _selectedCategory,
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.item != null;

    return AlertDialog(
      title: Text(isEdit ? 'Edit Item' : 'Tambah Item'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Field: Nama Item
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Nama Item',
                  border: OutlineInputBorder(),
                  hintText: 'Contoh: Beras, Susu, dll',
                  prefixIcon: Icon(Icons.shopping_bag),
                ),
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama item tidak boleh kosong';
                  }
                  if (value.trim().length < 2) {
                    return 'Nama minimal 2 karakter';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              // Field: Jumlah
              TextFormField(
                controller: _quantityController,
                decoration: InputDecoration(
                  labelText: 'Jumlah',
                  border: OutlineInputBorder(),
                  hintText: '1',
                  prefixIcon: Icon(Icons.numbers),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Jumlah tidak boleh kosong';
                  }
                  final quantity = int.tryParse(value);
                  if (quantity == null) {
                    return 'Jumlah harus berupa angka';
                  }
                  if (quantity <= 0) {
                    return 'Jumlah harus lebih dari 0';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              // Field: Kategori
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: CategoryList.all
                    .map((category) => DropdownMenuItem(
                  value: category,
                  child: Text(category),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value ?? 'Makanan';
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Kategori harus dipilih';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        // Tombol Batal
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Batal'),
        ),

        // Tombol Simpan/Update
        ElevatedButton(
          onPressed: _handleSave,
          child: Text(isEdit ? 'Update' : 'Simpan'),
        ),
      ],
    );
  }
}