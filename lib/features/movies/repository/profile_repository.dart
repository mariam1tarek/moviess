import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/features/movies/model/user_model.dart';

class ProfileRepository {
  ProfileRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
      : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  static const String defaultAvatar = 'assets/images/avater1.png';

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Future<UserModel?> getCurrentUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    final data = doc.data();

    if (data == null) {
      return UserModel(
        uid: user.uid,
        name: user.displayName ?? '',
        email: user.email ?? '',
        avatar: defaultAvatar,
      );
    }

    final saved = UserModel.fromMap(data);
    return UserModel(
      uid: user.uid,
      name: saved.name,
      email: saved.email,
      phone: saved.phone,
      avatar: saved.avatar.isEmpty ? defaultAvatar : saved.avatar,
    );
  }

  Future<void> updateProfile({
    required String name,
    required String phone,
    required String avatar,
  }) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'user-not-found');
    }

    await _firestore.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'name': name,
      'phone': phone,
      'avatar': avatar,
      'email': user.email ?? '',
    }, SetOptions(merge: true));
    await user.updateDisplayName(name);
  }
}