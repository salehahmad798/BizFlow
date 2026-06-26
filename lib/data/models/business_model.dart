class BusinessModel {
  final String id;
  final String name;
  final String legalType;
  final String industry;
  final String country;
  final String subscriptionPlan; // Basic, Standard, Premium
  final String billingCycle; // Monthly, Annually
  final String ownerId;
  final DateTime createdAt;

  BusinessModel({
    required this.id,
    required this.name,
    required this.legalType,
    required this.industry,
    required this.country,
    required this.subscriptionPlan,
    required this.billingCycle,
    required this.ownerId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'legalType': legalType,
      'industry': industry,
      'country': country,
      'subscriptionPlan': subscriptionPlan,
      'billingCycle': billingCycle,
      'ownerId': ownerId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory BusinessModel.fromMap(Map<String, dynamic> map) {
    return BusinessModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      legalType: map['legalType'] ?? '',
      industry: map['industry'] ?? '',
      country: map['country'] ?? '',
      subscriptionPlan: map['subscriptionPlan'] ?? 'Basic',
      billingCycle: map['billingCycle'] ?? 'Monthly',
      ownerId: map['ownerId'] ?? '',
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
    );
  }
}
