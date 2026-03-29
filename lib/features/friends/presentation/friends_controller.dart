import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tenten/features/auth/presentation/auth_controller.dart';
import 'package:tenten/features/friends/data/friends_repository.dart';
import 'package:tenten/features/friends/domain/friend.dart';
import 'package:tenten/services/firebase_providers.dart';

final friendsRepositoryProvider = Provider<FriendsRepository>((ref) {
  return FriendsRepository(ref.read(firestoreProvider));
});

final friendsProvider = StreamProvider<List<Friend>>((ref) {
  final uid = ref.watch(authStateProvider).value?.uid;
  if (uid == null) return const Stream.empty();
  return ref.watch(friendsRepositoryProvider).watchFriends(uid);
});
