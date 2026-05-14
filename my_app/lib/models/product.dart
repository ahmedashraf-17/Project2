class Product {
  final String id;
  String name;
  int quantity;
  double price;
  String priority;
  bool isPurchased;
  DateTime createdAt;
  String? notes;
  String category;
  int recurringDays;
  DateTime? lastPurchased;

  Product({
    required this.id,
    required this.name,
    this.quantity = 1,
    this.price = 0.0,
    this.priority = 'Medium',
    this.isPurchased = false,
    required this.createdAt,
    this.notes,
    this.category = 'Other',
    this.recurringDays = 0,
    this.lastPurchased,
  });

  double get totalPrice => price * quantity;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'price': price,
      'priority': priority,
      'isPurchased': isPurchased,
      'createdAt': createdAt.toIso8601String(),
      'notes': notes,
      'category': category,
      'recurringDays': recurringDays,
      'lastPurchased': lastPurchased?.toIso8601String(),
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      quantity: map['quantity'],
      price: map['price'],
      priority: map['priority'],
      isPurchased: map['isPurchased'],
      createdAt: DateTime.parse(map['createdAt']),
      notes: map['notes'],
      category: map['category'] ?? 'Other',
      recurringDays: map['recurringDays'] ?? 0,
      lastPurchased: map['lastPurchased'] != null 
          ? DateTime.parse(map['lastPurchased']) 
          : null,
    );
  }
}