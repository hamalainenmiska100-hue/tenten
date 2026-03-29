import 'package:cloud_firestore/cloud_firestore.dart';

class SafetyService {
  SafetyService(this._firestore);
  final FirebaseFirestore _firestore;

  Future<void> muteUser(String myUid, String targetUid) {
    return _firestore.collection('users').doc(myUid).set({
      'safety': {
        'mutedUserIds': FieldValue.arrayUnion([targetUid]),
      }
    }, SetOptions(merge: true));
  }

  Future<void> blockUser(String myUid, String targetUid) {
    return _firestore.collection('users').doc(myUid).set({
      'safety': {
        'blockedUserIds': FieldValue.arrayUnion([targetUid]),
      }
    }, SetOptions(merge: true));
  }

  Future<void> setAutoPlay(String myUid, bool enabled) {
    return _firestore.collection('users').doc(myUid).set({
      'safety': {'autoPlayVoice': enabled}
    }, SetOptions(merge: true));
  }
}
