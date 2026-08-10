import 'package:chat_app/core/errors/error_handler.dart';
import 'package:chat_app/core/errors/error_model.dart';
import 'package:chat_app/core/networking/api_result.dart';
import 'package:chat_app/features/auth/data/dataService/firebase_service.dart';
import 'package:chat_app/features/auth/data/dataService/firestore_service.dart';
import 'package:chat_app/features/auth/data/model/user_model.dart';
import 'package:chat_app/features/auth/domain/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepoImpl extends AuthRepo {
  final FirebaseService _firebaseService;
  final FirestoreService _firestoreService;
  AuthRepoImpl({
    required this._firebaseService,
    required this._firestoreService,
  });

  @override
  Future<ApiResult<UserModel?>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final user = await _firebaseService.signInWithEmailAndPassword(
        email,
        password,
      );

      UserModel? userModel = await _firestoreService.getUser(user!.uid);
      return ApiResult.success(userModel!);
    } on FirebaseAuthException catch (error) {
      final message = ErrorHandler.handle(error);
      return ApiResult.failure(message);
    } catch (e) {
      return ApiResult.failure(
        FirebaseErrorModel.fromUnknown(errorMessage: e.toString()),
      );
    }
  }

  @override
  Future<ApiResult<User?>> registerWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    try {
      await _firebaseService.registerWithEmailAndPassword(
        email,
        password,
        name,
      );

      return ApiResult.success(null);
    } on FirebaseAuthException catch (error) {
      final message = ErrorHandler.handle(error);
      return ApiResult.failure(message);
    } catch (e) {
      return ApiResult.failure(
        FirebaseErrorModel.fromUnknown(errorMessage: e.toString()),
      );
    }
  }

  @override
  Future<ApiResult<UserModel?>> verifyEmail(String email) async {
    try {
      final isVerified = await _firebaseService.checkEmailVerified();

      if (!isVerified) {
        return ApiResult.failure(
          FirebaseErrorModel.fromUnknown(errorMessage: 'Email not verified'),
        );
      }
      final currentUser = await _firebaseService.getCurrentUser();

      final userModel = UserModel(
        id: currentUser!.uid,
        name: currentUser.displayName ?? '',
        email: currentUser.email ?? '',
        photoUrl: currentUser.photoURL ?? '',
        isOnline: true,
        lastSeen: DateTime.now(),
        createdAt: DateTime.now(),
      );

      await _firestoreService.createUser(userModel);

      return ApiResult.success(userModel);
    } on FirebaseAuthException catch (error) {
      final message = ErrorHandler.handle(error);
      return ApiResult.failure(message);
    } catch (e) {
      return ApiResult.failure(
        FirebaseErrorModel.fromUnknown(errorMessage: e.toString()),
      );
    }
  }

  @override
  Future<ApiResult<void>?> logout() async {
    try{
      await _firebaseService.logout();
      return ApiResult.success(null) ;
    
    }on FirebaseAuthException catch (error) {
      final message = ErrorHandler.handle(error);
      return ApiResult.failure(message);
    } catch (e) {
      return ApiResult.failure(
        FirebaseErrorModel.fromUnknown(errorMessage: e.toString()),
      );
    }
  }

  @override
  Future<ApiResult<void>> resetPassword(String email) async {
    try {
      await _firebaseService.resetPassword(email);
      return ApiResult.success(null);
    } on FirebaseAuthException catch (error) {
      final message = ErrorHandler.handle(error);
      return ApiResult.failure(message);
    } catch (e) {
      return ApiResult.failure(
        FirebaseErrorModel.fromUnknown(errorMessage: e.toString()),
      );
    }
  }

@override
 Future<ApiResult<void>?> resendEmail()async{

    try{
      await _firebaseService.resendEmail();
      return ApiResult.success(null) ;
    
    }on FirebaseAuthException catch (error) {
      final message = ErrorHandler.handle(error);
      return ApiResult.failure(message);
    } catch (e) {
      return ApiResult.failure(
        FirebaseErrorModel.fromUnknown(errorMessage: e.toString()),
      );
    }
  }




 }


