import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tenten/features/auth/data/auth_repository.dart';
import 'package:tenten/services/firebase_providers.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.read(firebaseAuthProvider), ref.read(firestoreProvider));
});

final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});

final authControllerProvider = StateNotifierProvider<AuthController, AsyncValue<void>>((ref) {
  return AuthController(ref.watch(authRepositoryProvider));
});

class AuthController extends StateNotifier<AsyncValue<void>> {
  AuthController(this._repo) : super(const AsyncData(null));

  final AuthRepository _repo;

  Future<void> signInGoogle() => _run(_repo.signInWithGoogle);
  Future<void> signInApple() => _run(_repo.signInWithApple);
  Future<void> signInEmail(String email, String password) {
    return _run(() => _repo.signInWithEmail(email: email, password: password));
  }

  Future<void> signOut() => _run(_repo.signOut);

  Future<void> _run(Future<dynamic> Function() op) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async => op());
    if (!mounted) return;
    state = const AsyncData(null);
  }
}
