import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer_model.dart';

class CustomerRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<CustomerModel>> getCustomers(String businessId) async {
    final snapshot = await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('customers')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => CustomerModel.fromMap(doc.data())).toList();
  }

  Stream<List<CustomerModel>> getCustomersStream(String businessId) {
    return _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('customers')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => CustomerModel.fromMap(doc.data())).toList());
  }

  Future<CustomerModel> getCustomer(String businessId, String customerId) async {
    final doc = await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('customers')
        .doc(customerId)
        .get();
    return CustomerModel.fromMap(doc.data()!);
  }

  Future<void> addCustomer(String businessId, CustomerModel customer) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('customers')
        .doc(customer.id)
        .set(customer.toMap());
  }

  Future<void> updateCustomer(String businessId, CustomerModel customer) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('customers')
        .doc(customer.id)
        .update(customer.toMap());
  }

  Future<void> deleteCustomer(String businessId, String customerId) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('customers')
        .doc(customerId)
        .delete();
  }
}
