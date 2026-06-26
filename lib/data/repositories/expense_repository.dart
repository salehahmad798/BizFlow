import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/expense_model.dart';

class ExpenseRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<ExpenseModel>> getExpenses(String businessId) async {
    final snapshot = await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('expenses')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => ExpenseModel.fromMap(doc.data())).toList();
  }

  Stream<List<ExpenseModel>> getExpensesStream(String businessId) {
    return _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('expenses')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ExpenseModel.fromMap(doc.data())).toList());
  }

  Future<void> addExpense(String businessId, ExpenseModel expense) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('expenses')
        .doc(expense.id)
        .set(expense.toMap());
  }

  Future<void> updateExpense(String businessId, ExpenseModel expense) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('expenses')
        .doc(expense.id)
        .update(expense.toMap());
  }

  Future<void> deleteExpense(String businessId, String expenseId) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('expenses')
        .doc(expenseId)
        .delete();
  }
}
