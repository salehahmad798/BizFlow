import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/business_model.dart';

class BusinessRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<BusinessModel> registerBusiness({
    required String name,
    required String legalType,
    required String industry,
    required String country,
    required String subscriptionPlan,
    required String billingCycle,
    required String ownerId,
  }) async {
    final docRef = _firestore.collection('businesses').doc();
    final business = BusinessModel(
      id: docRef.id,
      name: name,
      legalType: legalType,
      industry: industry,
      country: country,
      subscriptionPlan: subscriptionPlan,
      billingCycle: billingCycle,
      ownerId: ownerId,
      createdAt: DateTime.now(),
    );

    await docRef.set(business.toMap());
    await _firestore.collection('users').doc(ownerId).update({
      'businessId': business.id,
    });

    return business;
  }

  Future<BusinessModel?> getBusinessById(String businessId) async {
    final doc = await _firestore.collection('businesses').doc(businessId).get();
    if (doc.exists && doc.data() != null) {
      return BusinessModel.fromMap(doc.data()!);
    }
    return null;
  }
}
