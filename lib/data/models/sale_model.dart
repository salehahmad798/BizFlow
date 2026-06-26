class SaleItem {
  final String productId;
  final String productName;
  final double price;
  final int quantity;
  final double total;

  SaleItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.total,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'price': price,
      'quantity': quantity,
      'total': total,
    };
  }

  factory SaleItem.fromMap(Map<String, dynamic> map) {
    return SaleItem(
      productId: map['productId'] ?? '',
      productName: map['productName'] ?? '',
      price: map['price']?.toDouble() ?? 0.0,
      quantity: map['quantity']?.toInt() ?? 0,
      total: map['total']?.toDouble() ?? 0.0,
    );
  }
}

class SaleModel {
  final String id;
  final String businessId;
  final String? customerId;
  final String? customerName;
  final List<SaleItem> items;
  final double subtotal;
  final double? discount;
  final double? tax;
  final double total;
  final String paymentMethod;
  final String status;
  final String? invoiceNumber;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  SaleModel({
    required this.id,
    required this.businessId,
    this.customerId,
    this.customerName,
    required this.items,
    required this.subtotal,
    this.discount,
    this.tax,
    required this.total,
    required this.paymentMethod,
    required this.status,
    this.invoiceNumber,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'businessId': businessId,
      'customerId': customerId,
      'customerName': customerName,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subtotal,
      'discount': discount,
      'tax': tax,
      'total': total,
      'paymentMethod': paymentMethod,
      'status': status,
      'invoiceNumber': invoiceNumber,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory SaleModel.fromMap(Map<String, dynamic> map) {
    return SaleModel(
      id: map['id'] ?? '',
      businessId: map['businessId'] ?? '',
      customerId: map['customerId'],
      customerName: map['customerName'],
      items: (map['items'] as List<dynamic>?)
              ?.map((item) => SaleItem.fromMap(item as Map<String, dynamic>))
              .toList() ??
          [],
      subtotal: map['subtotal']?.toDouble() ?? 0.0,
      discount: map['discount']?.toDouble(),
      tax: map['tax']?.toDouble(),
      total: map['total']?.toDouble() ?? 0.0,
      paymentMethod: map['paymentMethod'] ?? 'Cash',
      status: map['status'] ?? 'Completed',
      invoiceNumber: map['invoiceNumber'],
      notes: map['notes'],
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now(),
      updatedAt: map['updatedAt'] != null 
          ? DateTime.parse(map['updatedAt']) 
          : DateTime.now(),
    );
  }
}
