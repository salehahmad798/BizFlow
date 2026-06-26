class ProductModel {
  final String id;
  final String businessId;
  final String name;
  final String? description;
  final String? category;
  final String? sku;
  final String? barcode;
  final double price;
  final double cost;
  final int stock;
  final int? lowStockAlert;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductModel({
    required this.id,
    required this.businessId,
    required this.name,
    this.description,
    this.category,
    this.sku,
    this.barcode,
    required this.price,
    required this.cost,
    required this.stock,
    this.lowStockAlert,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'businessId': businessId,
      'name': name,
      'description': description,
      'category': category,
      'sku': sku,
      'barcode': barcode,
      'price': price,
      'cost': cost,
      'stock': stock,
      'lowStockAlert': lowStockAlert,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] ?? '',
      businessId: map['businessId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'],
      category: map['category'],
      sku: map['sku'],
      barcode: map['barcode'],
      price: map['price']?.toDouble() ?? 0.0,
      cost: map['cost']?.toDouble() ?? 0.0,
      stock: map['stock']?.toInt() ?? 0,
      lowStockAlert: map['lowStockAlert']?.toInt(),
      imageUrl: map['imageUrl'],
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now(),
      updatedAt: map['updatedAt'] != null 
          ? DateTime.parse(map['updatedAt']) 
          : DateTime.now(),
    );
  }

  bool get isLowStock => lowStockAlert != null && stock <= lowStockAlert!;

  ProductModel copyWith({
    String? id,
    String? businessId,
    String? name,
    String? description,
    String? category,
    String? sku,
    String? barcode,
    double? price,
    double? cost,
    int? stock,
    int? lowStockAlert,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      businessId: businessId ?? this.businessId,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      sku: sku ?? this.sku,
      barcode: barcode ?? this.barcode,
      price: price ?? this.price,
      cost: cost ?? this.cost,
      stock: stock ?? this.stock,
      lowStockAlert: lowStockAlert ?? this.lowStockAlert,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
