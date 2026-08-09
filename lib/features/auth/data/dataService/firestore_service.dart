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

    if (doc.exists) {
      return UserModel.fromMap(doc.data() as Map<String, dynamic>);
    } else {
      return null;
    }
  }

  Future<void> updateUserOnlineState(String userId, bool isOnline) async {
    try {
      await _firebaseFirestore.collection(_collectionName).doc(userId).update({
        "isOnline": isOnline,
        "lastSeen": DateTime.now().microsecondsSinceEpoch,
      });
    } catch (e) {
      throw Exception("Failed to update user :${e.toString}");
    }
  }

  Future<void> deleteAccount(String userId) async {
    try {
      await _firebaseFirestore.collection(_collectionName).doc(userId).delete();
    } catch (e) {
      throw Exception("Failed to delete account : ${e.toString()}");
    }
  }
}
