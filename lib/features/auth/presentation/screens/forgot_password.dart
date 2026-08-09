import 'package:chat_app/core/helper/extentions.dart';
import 'package:chat_app/core/theme/app_theme.dart';
import 'package:chat_app/core/validation/email_validation.dart';
import 'package:chat_app/core/widget/app_button.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widget/auth_field_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80.h,
        title: Text("Forgot Passwrod"),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 250.w,
                  child: Text(
                    "Enter your email to receive a password reset link",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),

              SizedBox(height: 60.h),

              // center icon
              Container(
                width: 100.w,
                height: 100.h,

                decoration: BoxDecoration(
                  color: AppTheme.iconBackColor,
                  borderRadius: BorderRadius.circular(50.r),
                ),
                child: Icon(
                  Icons.lock_reset,
                  color: AppTheme.primaryColor,
                  size: 50,
                ),
              ),

              SizedBox(height: 50.h),

              // email field
              Form(
                key: context.read<AuthCubit>().formKey,
                child: AuthFieldText(
                  myController: context.read<AuthCubit>().emailController,
                  prefixIcon: Icon(Icons.email),
                  validator: (value) => EmailValidation.email(value),
                  labelText: "Email Address",
                ),
              ),
              SizedBox(height: 30.h),

              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) async {
                  if (state is ResetPasswordSuccess) {
                    showTopSnackBar(
                      Overlay.of(context),
                      CustomSnackBar.success(
                        message: "Password reset email sent successfully !",
                      ),
                    );
                    await Future.delayed(Duration(seconds: 2));
                    if (context.mounted) {
                      context.pop();
                    }
                  } else if (state is ResetPasswordFailure) {
                    showTopSnackBar(
                      Overlay.of(context),
                      CustomSnackBar.error(message: state.message),
                    );
                  }
                },
                builder: (context, state) {
                  return AppButton(
                    isLoading: state is ResetPasswordLoading,

                    onPressed: () {
                      context.read<AuthCubit>().resetPassword();
                    },
                    title: "Send Reset Link",
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
