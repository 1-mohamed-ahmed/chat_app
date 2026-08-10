// import 'package:chat_app/features/auth/data/dataService/firestore_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  final FirebaseAuth _firebaseAuth;
  // final FirestoreService _firestoreService;

  FirebaseService({FirebaseAuth? firebaseAuth})
    : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();
  // get current user
  Future<User?> getCurrentUser() async{
    final user= _firebaseAuth.currentUser;
    if(user == null){
      return null;
    } 
    await user.reload();
    final currentUser =  _firebaseAuth.currentUser;
    return currentUser;
  }

  // signIn With Email And Password
  Future<User?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    final result = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    User? user = result.user;
    if (user == null) {
      return null;
    }
    await user.reload();
    final currentUser = _firebaseAuth.currentUser;

    if (currentUser == null) {
      return null;
    }
    if (!currentUser.emailVerified) {
      await _firebaseAuth.currentUser?.delete();
      await _firebaseAuth.signOut();
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'user not found',
      );
    }

    return currentUser;
  }

  // register width email and password and name then store all data in fire store

  Future<User?> registerWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    final result = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    User? user = result.user;

    if (user == null) {
      return null;
    }
    await _firebaseAuth.currentUser!.sendEmailVerification();
    await user.updateDisplayName(name);
    return user;
  }

  Future<bool> checkEmailVerified() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      return false;
    }

    await user.reload();

    final updatedUser = _firebaseAuth.currentUser;

    return updatedUser?.emailVerified ?? false;
  }

  // reset Password by email
  Future<void> resetPassword(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  // logout from app without delete account

  Future<void> logout()async{
    await _firebaseAuth.signOut();
  }

  Future<void> resendEmail()async{
    await _firebaseAuth.currentUser!.sendEmailVerification();
  }



}
