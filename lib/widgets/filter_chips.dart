/// Widget untuk filter chips
/// File: lib/widgets/filter_chips.dart

import 'package:flutter/material.dart';

/// Enum untuk filter shopping
enum ShoppingFilter { semua, dibeli, belumDibeli }

class FilterChips extends StatelessWidget {
  final ShoppingFilter currentFilter;
  final Function(ShoppingFilter) onFilterChanged;
  final int totalItems;
  final int purchasedItems;
  final int unpurchasedItems;

  const FilterChips({
    Key? key,
    required this.currentFilter,
    required this.onFilterChanged,
    required this.totalItems,
    required this.purchasedItems,
    required this.unpurchasedItems,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            // Label "Filter:"
            Text(
              'Filter: ',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            SizedBox(width: 8),

            // Chip Semua
            ChoiceChip(
              label: Text('Semua ($totalItems)'),
              selected: currentFilter == ShoppingFilter.semua,
              onSelected: (selected) {
                if (selected) {
                  onFilterChanged(ShoppingFilter.semua);
                }
              },
            ),
            SizedBox(width: 8),

            // Chip Dibeli
            ChoiceChip(
              label: Text('Dibeli ($purchasedItems)'),
              selected: currentFilter == ShoppingFilter.dibeli,
              onSelected: (selected) {
                if (selected) {
                  onFilterChanged(ShoppingFilter.dibeli);
                }
              },
            ),
            SizedBox(width: 8),

            // Chip Belum Dibeli
            ChoiceChip(
              label: Text('Belum ($unpurchasedItems)'),
              selected: currentFilter == ShoppingFilter.belumDibeli,
              onSelected: (selected) {
                if (selected) {
                  onFilterChanged(ShoppingFilter.belumDibeli);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}