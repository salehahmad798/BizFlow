import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/supplier_model.dart';

class SupplierRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<SupplierModel>> getSuppliers(String businessId) async {
    final snapshot = await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('suppliers')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => SupplierModel.fromMap(doc.data())).toList();
  }

  Stream<List<SupplierModel>> getSuppliersStream(String businessId) {
    return _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('suppliers')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => SupplierModel.fromMap(doc.data())).toList());
  }

  Future<void> addSupplier(String businessId, SupplierModel supplier) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('suppliers')
        .doc(supplier.id)
        .set(supplier.toMap());
  }

  Future<void> updateSupplier(String businessId, SupplierModel supplier) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('suppliers')
        .doc(supplier.id)
        .update(supplier.toMap());
  }

  Future<void> deleteSupplier(String businessId, String supplierId) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('suppliers')
        .doc(supplierId)
        .delete();
  }
}
