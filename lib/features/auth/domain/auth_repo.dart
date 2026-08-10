import 'package:chat_app/core/networking/api_result.dart';
import 'package:chat_app/features/auth/data/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
abstract class AuthRepo {
  Future<ApiResult<UserModel?>> signInWithEmailAndPassword(String email, String password);
  Future<ApiResult<User?>> registerWithEmailAndPassword(String email, String password , String name);
  Future<ApiResult<UserModel?>> verifyEmail(String email);
  Future<ApiResult<void>> resetPassword(String email);
  Future<ApiResult<void>?> logout();
   Future<ApiResult<void>?> resendEmail();
}