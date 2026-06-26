import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/notification_model.dart';

class NotificationRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<NotificationModel>> getNotifications(String businessId) async {
    final snapshot = await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('notifications')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => NotificationModel.fromMap(doc.data())).toList();
  }

  Stream<List<NotificationModel>> getNotificationsStream(String businessId) {
    return _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('notifications')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => NotificationModel.fromMap(doc.data())).toList());
  }

  Future<void> addNotification(String businessId, NotificationModel notification) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('notifications')
        .doc(notification.id)
        .set(notification.toMap());
  }

  Future<void> markAsRead(String businessId, String notificationId) async {
    await _firestore
        .collection('businesses')
        .doc(businessId)
        .collection('notifications')
        .doc(notificationId)
        .update({'isRead': true});
  }
}
