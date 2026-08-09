import 'package:chat_app/core/errors/error_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ErrorHandler {


  static FirebaseErrorModel handle(FirebaseAuthException error) {
    
    switch (error.code) {
      case 'invalid-credential':
        return FirebaseErrorModel(
          code: 'invalid-credential',
          message: 'Email or password is incorrect',
        );
      case 'user-not-found':
        return const FirebaseErrorModel(
          code: 'user-not-found',
          message: 'No user found with this email',
        );
      case 'wrong-password':
        return const FirebaseErrorModel(
          code: 'wrong-password',
          message: 'Wrong password',
        );
      case 'invalid-email':
        return const FirebaseErrorModel(
          code: 'invalid-email',
          message: 'Invalid email address',
        );
      case 'user-disabled':
        return const FirebaseErrorModel(
          code: 'user-disabled',
          message: 'This account has been disabled',
        );
      case 'too-many-requests':
        return const FirebaseErrorModel(
          code: 'too-many-requests',
          message: 'Too many attempts. Please try again later',
        );
      case 'network-request-failed':
        return const FirebaseErrorModel(
          code: 'network-request-failed',
          message: 'Please check your internet connection',
        );
      case 'email-already-in-use':
        return const FirebaseErrorModel(
          code: 'network-request-failed',
          message: 'This email is already registered',
        );
      default:
        return const FirebaseErrorModel(
          code: 'unknown',
          message: 'Something went wrong. Please try again',
        );
    }
  }

}