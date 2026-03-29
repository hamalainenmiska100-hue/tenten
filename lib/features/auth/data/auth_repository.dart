import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:tenten/features/auth/domain/app_user.dart';

class AuthRepository {
  AuthRepository(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<UserCredential> signInWithGoogle() async {
    final user = await GoogleSignIn().signIn();
    final auth = await user?.authentication;
    if (auth == null) {
      throw Exception('Google sign in aborted');
    }
    final credential = GoogleAuthProvider.credential(
      accessToken: auth.accessToken,
      idToken: auth.idToken,
    );
    final result = await _auth.signInWithCredential(credential);
    await _upsertUser(result.user);
    return result;
  }

  Future<UserCredential> signInWithApple() async {
    final apple = await SignInWithApple.getAppleIDCredential(
      scopes: [AppleIDAuthorizationScopes.email],
    );
    final credential = OAuthProvider('apple.com').credential(
      idToken: apple.identityToken,
      accessToken: apple.authorizationCode,
    );
    final result = await _auth.signInWithCredential(credential);
    await _upsertUser(result.user);
    return result;
  }

  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _auth.signInWithEmailAndPassword(email: email, password: password);
      await _upsertUser(result.user);
      return result;
    } on FirebaseAuthException catch (e) {
      if (e.code != 'user-not-found') rethrow;
      final created = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      await _upsertUser(created.user);
      return created;
    }
  }

  Future<void> signOut() => _auth.signOut();

  Future<void> _upsertUser(User? user) async {
    if (user == null) return;
    final username = (user.displayName ?? user.email?.split('@').first ?? 'user_${user.uid.substring(0, 5)}')
        .replaceAll(' ', '_')
        .toLowerCase();
    final appUser = AppUser(
      id: user.uid,
      username: username,
      email: user.email,
      photoUrl: user.photoURL,
      createdAt: user.metadata.creationTime ?? DateTime.now(),
    );
    await _firestore.collection('users').doc(user.uid).set(appUser.toMap(), SetOptions(merge: true));
  }
}
