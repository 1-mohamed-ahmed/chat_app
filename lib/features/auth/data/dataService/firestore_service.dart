import 'package:chat_app/core/errors/error_model.dart';
import 'package:chat_app/core/networking/api_result.dart';
import 'package:chat_app/features/auth/data/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firebaseFirestore;

  const FirestoreService({required this._firebaseFirestore});

  final String _collectionName = "users";

  // create new user
  Future<void> createUser(UserModel user) async {
    await _firebaseFirestore
        .collection(_collectionName)
        .doc(user.id)
        .set(user.toMap());
  }

  // get user from firestore to check from login user
  Future<UserModel?> getUser(String id) async {
    DocumentSnapshot? doc = await _firebaseFirestore
        .collection(_collectionName)
        .doc(id)
        .get();


  if (!doc.exists || doc.data() == null) {
    return null;
  }


      return UserModel.fromMap(doc.data() as Map<String, dynamic>);
  }

  Future<void> updateUserOnlineState(String userId, bool isOnline) async {
    try {
      await _firebaseFirestore.collection(_collectionName).doc(userId).update({
        "isOnline": isOnline,
        "lastSeen": Timestamp.now(),
      });
    } catch (e) {
      throw Exception("Failed to update user :${e.toString}");
    }
  }

  Future<void> deleteAccount(String userId) async {
    try {
      await _firebaseFirestore.collection(_collectionName).doc(userId).delete();
    } catch (e) {
      throw ApiResult.failure(
        FirebaseErrorModel.fromUnknown(errorMessage: e.toString()),
      );
    }
  }
}
