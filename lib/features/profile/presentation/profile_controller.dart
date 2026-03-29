import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tenten/features/auth/presentation/auth_controller.dart';
import 'package:tenten/features/presence/data/presence_repository.dart';
import 'package:tenten/services/firebase_providers.dart';

final presenceRepositoryProvider = Provider<PresenceRepository>((ref) {
  return PresenceRepository(ref.read(firestoreProvider));
});

class ProfileState {
  const ProfileState({this.availableToTalk = true, this.doNotDisturb = false});
  final bool availableToTalk;
  final bool doNotDisturb;

  ProfileState copyWith({bool? availableToTalk, bool? doNotDisturb}) {
    return ProfileState(
      availableToTalk: availableToTalk ?? this.availableToTalk,
      doNotDisturb: doNotDisturb ?? this.doNotDisturb,
    );
  }
}

final profileControllerProvider = StateNotifierProvider<ProfileController, ProfileState>((ref) {
  return ProfileController(ref);
});

class ProfileController extends StateNotifier<ProfileState> {
  ProfileController(this._ref) : super(const ProfileState());

  final Ref _ref;

  Future<void> setAvailable(bool value) async {
    state = state.copyWith(availableToTalk: value);
    await _sync();
  }

  Future<void> setDnd(bool value) async {
    state = state.copyWith(doNotDisturb: value);
    await _sync();
  }

  Future<void> _sync() async {
    final uid = _ref.read(authStateProvider).value?.uid;
    if (uid == null) return;
    await _ref.read(presenceRepositoryProvider).setToggles(
          uid: uid,
          availableToTalk: state.availableToTalk,
          doNotDisturb: state.doNotDisturb,
        );
  }
}
