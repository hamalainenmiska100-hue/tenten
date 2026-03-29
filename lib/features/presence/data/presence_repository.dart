import 'package:cloud_firestore/cloud_firestore.dart';

class PresenceRepository {
  PresenceRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> setOnline(String uid, bool online) {
    return _firestore.collection('users').doc(uid).set({
      'presence': {
        'online': online,
        'lastActive': DateTime.now().toIso8601String(),
      }
    }, SetOptions(merge: true));
  }

  Future<void> setToggles({
    required String uid,
    required bool availableToTalk,
    required bool doNotDisturb,
  }) {
    return _firestore.collection('users').doc(uid).set({
      'presence': {
        'availableToTalk': availableToTalk,
        'doNotDisturb': doNotDisturb,
        'lastActive': DateTime.now().toIso8601String(),
      }
    }, SetOptions(merge: true));
  }
}
