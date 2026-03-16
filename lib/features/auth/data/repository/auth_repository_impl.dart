import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:dalelak/features/profile/data/model/user_profile_data.dart';
import 'package:dalelak/features/profile/data/repository/profile_repository.dart';

import '../model/user_model.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    FirebaseAuth? auth,
    GoogleSignIn? googleSignIn,
    required ProfileRepository profileRepository,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn(),
        _profileRepository = profileRepository;

  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;
  final ProfileRepository _profileRepository;

  @override
  Stream<UserModel?> get authStateChanges =>
      _auth.authStateChanges().map(_userToModel);

  static UserModel? _userToModel(User? user) {
    if (user == null) return null;
    return UserModel(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
    );
  }

  @override
  Future<void> signInWithGoogle() async {
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return;

    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    await _auth.signInWithCredential(credential);
  }

  @override
  Future<void> signInWithEmailAndPassword(String email, String password) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  @override
  Future<void> signUpWithEmailAndPassword(
    String email,
    String password, {
    String? firstName,
    String? lastName,
    String? phone,
    String? address,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = cred.user;
    if (user != null) {
      if (firstName != null && lastName != null &&
          firstName.trim().isNotEmpty && lastName.trim().isNotEmpty) {
        await user.updateDisplayName('${firstName.trim()} ${lastName.trim()}');
      }
      final profile = UserProfileData(
        firstName: firstName?.trim(),
        lastName: lastName?.trim(),
        phone: phone?.trim(),
        address: address?.trim(),
        email: email.trim(),
        lastProfileUpdateAt: DateTime.now(),
      );
      await _profileRepository.saveProfile(user.uid, profile);
    }
  }

  @override
  Future<void> signOut() async {
    await Future.wait([_auth.signOut(), _googleSignIn.signOut()]);
  }
}
