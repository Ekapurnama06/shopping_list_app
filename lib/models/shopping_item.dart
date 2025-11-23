/// Model data untuk Shopping Item

class ShoppingItem {
  String id;
  String name;
  int quantity;
  String category;
  bool isPurchased;
  DateTime createdAt;

  /// Constructor
  ShoppingItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.category,
    this.isPurchased = false,
    required this.createdAt,
  });

  /// Konversi dari Map (JSON) ke Object ShoppingItem
  factory ShoppingItem.fromJson(Map<String, dynamic> json) {
    return ShoppingItem(
      id: json['id'] as String,
      name: json['name'] as String,
      quantity: json['quantity'] as int,
      category: json['category'] as String,
      isPurchased: json['isPurchased'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Konversi dari Object ShoppingItem ke Map (JSON)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'category': category,
      'isPurchased': isPurchased,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Copy with method
  ShoppingItem copyWith({
    String? id,
    String? name,
    int? quantity,
    String? category,
    bool? isPurchased,
    DateTime? createdAt,
  }) {
    return ShoppingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      category: category ?? this.category,
      isPurchased: isPurchased ?? this.isPurchased,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'ShoppingItem(id: $id, name: $name, quantity: $quantity, category: $category, isPurchased: $isPurchased)';
  }
}