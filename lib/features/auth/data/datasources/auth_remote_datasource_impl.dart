import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/error_handling/exceptions/auth_exception.dart';
import 'package:social_auth_task/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:social_auth_task/features/auth/data/models/user_model.dart';

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final GoogleSignIn _googleSignIn;
  final FacebookAuth _facebookAuth;
  final FirebaseAuth _firebaseAuth;

  AuthRemoteDataSourceImpl(
    this._googleSignIn,
    this._facebookAuth,
    this._firebaseAuth,
  );

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        throw UserCancelledException('User cancelled Google sign in');
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );

      final user = userCredential.user!;

      return UserModel(
        id: user.uid,
        email: user.email,
        displayName: user.displayName,
        photoUrl: user.photoURL,
      );
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException('Failed to sign in with Google: $e');
    }
  }

  @override
  Future<UserModel> signInWithFacebook() async {
    try {
      final LoginResult result = await _facebookAuth.login();

      if (result.status == LoginStatus.cancelled) {
        throw UserCancelledException('User cancelled Facebook sign in');
      }

      if (result.status != LoginStatus.success || result.accessToken == null) {
        throw AuthException(
          'Facebook sign in failed: ${result.message ?? "Unknown error"}',
        );
      }

      final OAuthCredential credential = FacebookAuthProvider.credential(
        result.accessToken!.tokenString,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );

      final user = userCredential.user!;

      return UserModel(
        id: user.uid,
        email: user.email,
        displayName: user.displayName,
        photoUrl: user.photoURL,
      );
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException('Failed to sign in with Facebook: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await Future.wait([
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
        _facebookAuth.logOut(),
      ]);
    } catch (e) {
      throw AuthException('Failed to sign out: $e');
    }
  }
}
