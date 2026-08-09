import 'package:chat_app/core/theme/app_color.dart';
import 'package:chat_app/core/helper/extentions.dart';
import 'package:chat_app/core/routes/routes.dart';
import 'package:chat_app/core/widget/app_button.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widget/button_and_or.dart';
import 'package:chat_app/features/auth/presentation/widget/signup_field.dart';
import 'package:chat_app/features/auth/presentation/widget/signup_header.dart';
import 'package:chat_app/features/auth/presentation/widget/social_icon_and_signup.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  Future<bool> _showExitDialog(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppColor.primaryColor,
            titleTextStyle: TextStyle(color: Colors.white, fontSize: 22.sp),
            title: const Text("Exit", textAlign: TextAlign.center),
            contentTextStyle: TextStyle(color: Colors.white, fontSize: 17.sp),
            content: const Text("Are you sure ? "),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text(
                  'cansle',
                  style: TextStyle(color: AppColor.buttonColor),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.buttonColor,
                ),
                child: const Text(
                  'Exit',
                  style: TextStyle(color: AppColor.primaryColor),
                ),
              ),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final shouldExit = await _showExitDialog(context);

        if (shouldExit && context.mounted) {
          SystemNavigator.pop();
        }
      },

      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  SizedBox(height: 14.h),

                  SignupHeader(),

                  SizedBox(height: 30.h),

                  SignupFields(),

                  SizedBox(height: 20.h),

                  BlocConsumer<AuthCubit, AuthState>(
                    listener: (context, state) {
                      if (state is SignUpSuccess) {
                        showTopSnackBar(
                          Overlay.of(context),
                          CustomSnackBar.info(
                            message: "Account created successfully! Please verify your email.",// "Account created successfully!"
                          ),
                        );
                        context.pushNamed(Routes.verifyEmail);


                      }
                      if (state is SignUpFailure) {
                        showTopSnackBar(
                          Overlay.of(context),
                          CustomSnackBar.error(message: state.message),
                        );
                      }
                    },
                    builder: (context, state) {
                      return ButtonAndOr(
                        isLoading: state is SignUpLoadingState,
                        title: " OR ",
                        titleButton: "Sign Up",
                        onPressed: () {
                          context
                              .read<AuthCubit>()
                              .registerWithEmailAndPassword();
                        },
                      );
                    },
                  ),

                  SocialIconAndSignup(
                    title: "I have an account ",
                    pageTitle: " Sign In",
                    onTapSignup: () {
                      context.pushNamedAndRemoveUntil(Routes.login);
                    },
                    onTapGoogle: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
