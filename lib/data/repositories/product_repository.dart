import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart' show debugPrint;
import '../models/product_model.dart';

class ProductRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<ProductModel>> getProducts(String businessId) async {
    final snapshot = await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('products')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => ProductModel.fromMap(doc.data())).toList();
  }

  Stream<List<ProductModel>> getProductsStream(String businessId) {
    return _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('products')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ProductModel.fromMap(doc.data())).toList());
  }

  Future<ProductModel> getProduct(String businessId, String productId) async {
    final doc = await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('products')
        .doc(productId)
        .get();
    return ProductModel.fromMap(doc.data()!);
  }

  // Future<void> addProduct(String businessId, ProductModel product) async {
  //   await _firestore
  //       .collection('businesses')
  //       .doc(businessId)
  //       .collection('products')
  //       .doc(product.id)
  //       .set(product.toMap());
  // }

Future<void> addProduct(
  String businessId,
  ProductModel product,
) async {
  await _firestore
      .collection('businesses')
      .doc(businessId)
      .collection('products')
      .doc(product.id)
      .set(product.toMap());

  debugPrint("Product Saved Successfully");
}
  Future<void> updateProduct(String businessId, ProductModel product) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('products')
        .doc(product.id)
        .update(product.toMap());
  }

  Future<void> deleteProduct(String businessId, String productId) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('products')
        .doc(productId)
        .delete();
  }
}
