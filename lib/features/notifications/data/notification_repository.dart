import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationRepository {
  NotificationRepository(this._firestore);
  final FirebaseFirestore _firestore;

  Future<void> createServerNotification({
    required String toUid,
    required String type,
    required Map<String, dynamic> payload,
  }) {
    return _firestore.collection('notifications').add({
      'toUid': toUid,
      'type': type,
      'payload': payload,
      'createdAt': FieldValue.serverTimestamp(),
      'status': 'pending',
    });
  }
}
