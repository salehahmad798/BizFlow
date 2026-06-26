class PurchaseItem {
  final String productId;
  final String productName;
  final double cost;
  final int quantity;
  final double total;

  PurchaseItem({
    required this.productId,
    required this.productName,
    required this.cost,
    required this.quantity,
    required this.total,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'cost': cost,
      'quantity': quantity,
      'total': total,
    };
  }

  factory PurchaseItem.fromMap(Map<String, dynamic> map) {
    return PurchaseItem(
      productId: map['productId'] ?? '',
      productName: map['productName'] ?? '',
      cost: map['cost']?.toDouble() ?? 0.0,
      quantity: map['quantity']?.toInt() ?? 0,
      total: map['total']?.toDouble() ?? 0.0,
    );
  }
}

class PurchaseModel {
  final String id;
  final String businessId;
  final String? supplierId;
  final String? supplierName;
  final List<PurchaseItem> items;
  final double subtotal;
  final double? tax;
  final double total;
  final String status;
  final DateTime? dueDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  PurchaseModel({
    required this.id,
    required this.businessId,
    this.supplierId,
    this.supplierName,
    required this.items,
    required this.subtotal,
    this.tax,
    required this.total,
    required this.status,
    this.dueDate,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'businessId': businessId,
      'supplierId': supplierId,
      'supplierName': supplierName,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subtotal,
      'tax': tax,
      'total': total,
      'status': status,
      'dueDate': dueDate?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory PurchaseModel.fromMap(Map<String, dynamic> map) {
    return PurchaseModel(
      id: map['id'] ?? '',
      businessId: map['businessId'] ?? '',
      supplierId: map['supplierId'],
      supplierName: map['supplierName'],
      items: (map['items'] as List<dynamic>?)
              ?.map((item) => PurchaseItem.fromMap(item as Map<String, dynamic>))
              .toList() ??
          [],
      subtotal: map['subtotal']?.toDouble() ?? 0.0,
      tax: map['tax']?.toDouble(),
      total: map['total']?.toDouble() ?? 0.0,
      status: map['status'] ?? 'Pending',
      dueDate: map['dueDate'] != null ? DateTime.parse(map['dueDate']) : null,
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now(),
      updatedAt: map['updatedAt'] != null 
          ? DateTime.parse(map['updatedAt']) 
          : DateTime.now(),
    );
  }
}
