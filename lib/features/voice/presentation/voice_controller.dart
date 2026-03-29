import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tenten/features/auth/presentation/auth_controller.dart';
import 'package:tenten/features/voice/data/voice_repository.dart';
import 'package:tenten/services/firebase_providers.dart';

final voiceRepositoryProvider = Provider<VoiceRepository>((ref) {
  return VoiceRepository(ref.read(firestoreProvider));
});

class VoiceState {
  const VoiceState({this.activeSessionId, this.isTalking = false, this.status = 'idle'});
  final String? activeSessionId;
  final bool isTalking;
  final String status;

  VoiceState copyWith({String? activeSessionId, bool? isTalking, String? status}) => VoiceState(
        activeSessionId: activeSessionId ?? this.activeSessionId,
        isTalking: isTalking ?? this.isTalking,
        status: status ?? this.status,
      );
}

final voiceControllerProvider = StateNotifierProvider<VoiceController, VoiceState>((ref) {
  return VoiceController(ref);
});

class VoiceController extends StateNotifier<VoiceState> {
  VoiceController(this._ref) : super(const VoiceState());

  final Ref _ref;

  Future<void> startHoldToTalk(String friendId) async {
    final me = _ref.read(authStateProvider).value?.uid;
    if (me == null) return;
    final sessionId = await _ref.read(voiceRepositoryProvider).startHoldToTalk(fromUid: me, toUid: friendId);
    state = state.copyWith(activeSessionId: sessionId, isTalking: true, status: 'live');
  }

  Future<void> stopHoldToTalk() async {
    final id = state.activeSessionId;
    if (id == null) return;
    await _ref.read(voiceRepositoryProvider).stopHoldToTalk(id);
    state = const VoiceState();
  }

  Future<void> ping(String friendId) async {
    final me = _ref.read(authStateProvider).value?.uid;
    if (me == null) return;
    await _ref.read(voiceRepositoryProvider).createPing(fromUid: me, toUid: friendId);
    state = state.copyWith(status: 'ping_sent');
  }
}
