import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tenten/features/friends/domain/friend.dart';

class FriendsRepository {
  FriendsRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Stream<List<Friend>> watchFriends(String uid) {
    return _firestore.collection('friendships').where('members', arrayContains: uid).snapshots().asyncMap((snap) async {
      final friendIds = snap.docs
          .where((d) => (d.data()['status'] as String?) == 'accepted')
          .map((d) => (d.data()['members'] as List).cast<String>().firstWhere((id) => id != uid))
          .toSet();
      if (friendIds.isEmpty) return <Friend>[];
      final users = await Future.wait(friendIds.map((id) => _firestore.collection('users').doc(id).get()));
      return users.where((u) => u.exists).map((u) => Friend.fromMap(u.id, u.data()!)).toList();
    });
  }

  Future<void> sendRequestByUsername({required String senderId, required String username}) async {
    final query = await _firestore.collection('users').where('username', isEqualTo: username.toLowerCase()).limit(1).get();
    if (query.docs.isEmpty) throw Exception('User not found');
    final receiver = query.docs.first;
    if (receiver.id == senderId) {
      throw Exception('User not found');
    }
    await _firestore.collection('friendships').add({
      'members': [senderId, receiver.id],
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'requestedBy': senderId,
    });
  }

  Future<void> respond({required String friendshipId, required bool accept}) {
    return _firestore.collection('friendships').doc(friendshipId).update({
      'status': accept ? 'accepted' : 'rejected',
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> addByInviteLink({required String senderId, required String token}) async {
    final doc = await _firestore.collection('inviteLinks').doc(token).get();
    final receiverId = doc.data()?['createdBy'] as String?;
    if (receiverId == null || receiverId == senderId) throw Exception('Invalid invite');
    await _firestore.collection('friendships').add({
      'members': [senderId, receiverId],
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'requestedBy': senderId,
      'fromInvite': true,
    });
  }
}
