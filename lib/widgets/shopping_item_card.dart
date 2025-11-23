/// Widget untuk menampilkan item card
/// File: lib/widgets/shopping_item_card.dart

import 'package:flutter/material.dart';
import '../models/shopping_item.dart';
import '../constants/categories.dart';
import '../utils/date_formatter.dart';

class ShoppingItemCard extends StatelessWidget {
  final ShoppingItem item;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ShoppingItemCard({
    Key? key,
    required this.item,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Konversi string kategori ke enum
    final category = CategoryExtension.fromString(item.category);

    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        // Checkbox untuk toggle status
        leading: Checkbox(
          value: item.isPurchased,
          onChanged: (value) => onToggle(),
        ),

        // Title (nama item)
        title: Text(
          item.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: item.isPurchased
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: item.isPurchased ? Colors.grey : Colors.black,
          ),
        ),

        // Subtitle (quantity, kategori, waktu)
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),

            // Quantity dan Kategori Chips
            Row(
              children: [
                // Quantity Chip
                Chip(
                  label: Text(
                    'Qty: ${item.quantity}',
                    style: TextStyle(fontSize: 12),
                  ),
                  backgroundColor: Colors.blue.shade100,
                ),
                SizedBox(width: 8),

                // Category Chip
                Chip(
                  label: Text(
                    '${category.icon} ${item.category}',
                    style: TextStyle(fontSize: 12),
                  ),
                  backgroundColor: category.color.withOpacity(0.2),
                ),
              ],
            ),
            SizedBox(height: 4),

            // Waktu dibuat
            Row(
              children: [
                Icon(Icons.access_time, size: 12, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  DateFormatter.formatDateTime(item.createdAt),
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),

        // Action Buttons (Edit & Delete)
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Edit Button
            IconButton(
              icon: Icon(Icons.edit, color: Colors.blue),
              onPressed: onEdit,
              tooltip: 'Edit Item',
            ),

            // Delete Button
            IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: onDelete,
              tooltip: 'Hapus Item',
            ),
          ],
        ),
      ),
    );
  }
}