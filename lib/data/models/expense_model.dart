class ExpenseModel {
  final String id;
  final String businessId;
  final String title;
  final String category;
  final double amount;
  final String? description;
  final DateTime date;
  final String? receiptUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  ExpenseModel({
    required this.id,
    required this.businessId,
    required this.title,
    required this.category,
    required this.amount,
    this.description,
    required this.date,
    this.receiptUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'businessId': businessId,
      'title': title,
      'category': category,
      'amount': amount,
      'description': description,
      'date': date.toIso8601String(),
      'receiptUrl': receiptUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'] ?? '',
      businessId: map['businessId'] ?? '',
      title: map['title'] ?? '',
      category: map['category'] ?? 'Other',
      amount: map['amount']?.toDouble() ?? 0.0,
      description: map['description'],
      date: map['date'] != null 
          ? DateTime.parse(map['date']) 
          : DateTime.now(),
      receiptUrl: map['receiptUrl'],
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now(),
      updatedAt: map['updatedAt'] != null 
          ? DateTime.parse(map['updatedAt']) 
          : DateTime.now(),
    );
  }
}
