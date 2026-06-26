import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/purchase_model.dart';

class PurchaseRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<PurchaseModel>> getPurchases(String businessId) async {
    final snapshot = await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('purchases')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => PurchaseModel.fromMap(doc.data())).toList();
  }

  Stream<List<PurchaseModel>> getPurchasesStream(String businessId) {
    return _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('purchases')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => PurchaseModel.fromMap(doc.data())).toList());
  }

  Future<void> addPurchase(String businessId, PurchaseModel purchase) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('purchases')
        .doc(purchase.id)
        .set(purchase.toMap());
  }

  Future<void> updatePurchase(String businessId, PurchaseModel purchase) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('purchases')
        .doc(purchase.id)
        .update(purchase.toMap());
  }

  Future<void> deletePurchase(String businessId, String purchaseId) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('purchases')
        .doc(purchaseId)
        .delete();
  }
}
