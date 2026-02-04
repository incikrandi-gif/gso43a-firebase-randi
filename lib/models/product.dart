class Product {
  final String? id;
  final String name;
  final String category;
  final String description;
  final double price;
  final int stock;
  final DateTime addedDate;

  Product({
    this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.stock,
    required this.addedDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'price': price,
      'stock': stock,
      'addedDate': addedDate.toIso8601String(),
    };
  }

  factory Product.fromMap(Map<String, dynamic> map, String id) {
    return Product(
      id: id,
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      stock: map['stock'] ?? 0,
      addedDate: map['addedDate'] != null 
          ? DateTime.parse(map['addedDate']) 
          : DateTime.now(),
    );
  }
}
