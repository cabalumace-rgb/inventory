class InventoryItem {
  final String id;
  final String itemName;
  final String? description;
  final String category;
  final int quantity;
  final double unitPrice;
  final String? supplier;
  final DateTime createdAt;
  final DateTime updatedAt;

  InventoryItem({
    required this.id,
    required this.itemName,
    this.description,
    required this.category,
    required this.quantity,
    required this.unitPrice,
    this.supplier,
    required this.createdAt,
    required this.updatedAt,
  });

  factory InventoryItem.fromJson(Map<String, dynamic> json) {
    return InventoryItem(
      id: json['id'],
      itemName: json['item_name'],
      description: json['description'],
      category: json['category'],
      quantity: json['quantity'] ?? 0,
      unitPrice: (json['unit_price'] ?? 0).toDouble(),
      supplier: json['supplier'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'item_name': itemName,
      'description': description,
      'category': category,
      'quantity': quantity,
      'unit_price': unitPrice,
      'supplier': supplier,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }

  InventoryItem copyWith({
    String? id,
    String? itemName,
    String? description,
    String? category,
    int? quantity,
    double? unitPrice,
    String? supplier,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InventoryItem(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
      description: description ?? this.description,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      supplier: supplier ?? this.supplier,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  double get totalValue => quantity * unitPrice;

  bool get isLowStock => quantity < 10;
}
