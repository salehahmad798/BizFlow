import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/sale_model.dart';

class SaleRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<SaleModel>> getSales(String businessId) async {
    final snapshot = await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('sales')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => SaleModel.fromMap(doc.data())).toList();
  }

  Stream<List<SaleModel>> getSalesStream(String businessId) {
    return _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('sales')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => SaleModel.fromMap(doc.data())).toList());
  }

  Future<void> addSale(String businessId, SaleModel sale) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('sales')
        .doc(sale.id)
        .set(sale.toMap());
  }

  Future<void> updateSale(String businessId, SaleModel sale) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('sales')
        .doc(sale.id)
        .update(sale.toMap());
  }

  Future<void> deleteSale(String businessId, String saleId) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('sales')
        .doc(saleId)
        .delete();
  }
}
