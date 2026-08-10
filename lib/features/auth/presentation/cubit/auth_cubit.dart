import 'package:chat_app/core/networking/api_result.dart';
import 'package:chat_app/features/auth/domain/auth_repo.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;

  AuthCubit({required this._authRepo}) : super(AuthInitState());

  //Controller
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  Future<void> signInWithEmailAndPassword() async {
    if (isClosed) return;
    if (!formKey.currentState!.validate()) {
      return;
    }
    if (formKey.currentState!.validate()) {
      emit(SignInLoadingState());
      final response = await _authRepo.signInWithEmailAndPassword(
        emailController.text,
        passwordController.text,
      );

      response.when(
        success: (userModel) {
          emit(SignInSuccess(user: userModel));
        },
        failure: (errorMessage) {
          emit(SignInFailure(message: errorMessage.message.toString()));
        },
      );
    }
  }

  Future<void> registerWithEmailAndPassword() async {
    if (isClosed) return;
    if (!formKey.currentState!.validate()) {
      return;
    }
    if (formKey.currentState!.validate()) {
      emit(SignUpLoadingState());
      final response = await _authRepo.registerWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text,
        nameController.text.trim(),
      );
      response.when(
        success: (userModel) {
          emit(SignUpSuccess());
        },
        failure: (errorMessage) {
          emit(SignUpFailure(message: errorMessage.message.toString()));
        },
      );
    }
  }

  Future<void> verifyEmail() async {
    if (isClosed) return;

    emit(VerifyLoadingState());
    final response = await _authRepo.verifyEmail(emailController.text.trim());
    response.when(
      success: (userModel) {
        emit(VerifySuccess(user: userModel));
      },
      failure: (errorMessage) {
        emit(VerifyFailure(message: errorMessage.message.toString()));
      },
    );
  }

  Future<void> resendEmailToVerified() async {
    if (isClosed) return;
    emit(ResendEmailLoading());
    final response = await _authRepo.resendEmail();
    response?.when(
      success: (userModel) {
        emit(ResendEmailSuccess());
      },
      failure: (errorMessage) {
        emit(ResendEmailFailure(message: errorMessage.message.toString()));
      },
    );
  }

  // reset Password
  Future<void> resetPassword() async {
    if (isClosed) return;
    if (!formKey.currentState!.validate()) {
      return;
    }
    if (formKey.currentState!.validate()) {
      emit(ResetPasswordLoading());
      final response = await _authRepo.resetPassword(
        emailController.text.trim(),
      );
      response.when(
        success: (userModel) {
          emit(ResetPasswordSuccess());
        },
        failure: (errorMessage) {
          emit(ResetPasswordFailure(message: errorMessage.message.toString()));
        },
      );
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
