import 'package:chat_app/features/auth/data/model/user_model.dart';
import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class AuthInitState extends AuthState {
  const AuthInitState();
}

// signin state 

class SignInLoadingState extends AuthState {
  const SignInLoadingState();
}
class SignInSuccess extends AuthState {
  final UserModel? user;
  const SignInSuccess({this.user});
  @override
  List<Object?> get props => [user];
}

class SignInFailure extends AuthState {
  final String message;
  const SignInFailure({required this.message});
  @override
  List<Object?> get props =>[message];
}
// signup state 

class SignUpLoadingState extends AuthState {
  const SignUpLoadingState();
}
class SignUpSuccess extends AuthState {
  final UserModel? user;
  const SignUpSuccess({this.user});
  @override
  List<Object?> get props => [user];
}

class SignUpFailure extends AuthState {
  final String message;
  const SignUpFailure({required this.message});
  @override
  List<Object?> get props =>[message];
}



// verify Email state 

class VerifyLoadingState extends AuthState {
  const VerifyLoadingState();
}
class VerifySuccess extends AuthState {
  final UserModel? user;
  const VerifySuccess({this.user});
  @override
  List<Object?> get props => [user];
}

class VerifyFailure extends AuthState {
  final String message;
  const VerifyFailure({required this.message});
  @override
  List<Object?> get props =>[message];
}


// reset password state 

class ResetPasswordLoading extends AuthState {
  const ResetPasswordLoading();
}
class ResetPasswordSuccess extends AuthState {
  const ResetPasswordSuccess();
}

class ResetPasswordFailure extends AuthState {
  final String message;
  const ResetPasswordFailure({required this.message});
  @override
  List<Object?> get props =>[message];
}


// Resed Email state 

class ResendEmailLoading extends AuthState {
  const ResendEmailLoading();
}
class ResendEmailSuccess extends AuthState {
  const ResendEmailSuccess();
}

class ResendEmailFailure extends AuthState {
  final String message;
  const ResendEmailFailure({required this.message});
  @override
  List<Object?> get props =>[message];
}