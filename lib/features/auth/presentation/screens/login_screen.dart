import 'package:chat_app/core/helper/extentions.dart';
import 'package:chat_app/core/routes/routes.dart';
import 'package:chat_app/core/theme/app_theme.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widget/button_and_or.dart';
import 'package:chat_app/features/auth/presentation/widget/login_fields.dart';
import 'package:chat_app/features/auth/presentation/widget/login_logo_and_text.dart';
import 'package:chat_app/features/auth/presentation/widget/show_exit_dialog.dart';
import 'package:chat_app/features/auth/presentation/widget/social_icon_and_signup.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

// ignore: must_be_immutable
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void dispose() {
    super.dispose();
  }

  // Cupertino Dialog

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final shouldExit = await showExitDialog(context);

        if (shouldExit && context.mounted) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 40.h),
                  const LoginLogoAndText(),
                  SizedBox(height: 20.h),

                  // password & email field
                  const LoginFields(),
                  SizedBox(height: 15.h),
                  // Forget Password
                  Align(
                    alignment: Alignment.centerLeft,
                    child: InkWell(
                      onTap: () {
                        context.pushNamed(Routes.forgetPassword);
                      },
                      child: Text(
                        "forget password ?",
                        textAlign: TextAlign.left,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 22.h),

                  // Login button
                  BlocConsumer<AuthCubit, AuthState>(
                    listener: (context, state) {
                      if (state is SignInSuccess) {
                        showTopSnackBar(
                          Overlay.of(context),
                          CustomSnackBar.success(
                            message: "logged in Successful",
                          ),
                        );

                        context.pushNamedAndRemoveUntil(Routes.homeScreen);


                      }
                      if (state is SignInFailure) {
                        showTopSnackBar(
                          Overlay.of(context),
                          CustomSnackBar.error(message: state.message),
                        );
                      }
                    },
                    builder: (context, state) {
                      return ButtonAndOr(
                        title: " OR ",
                        titleButton: "Sign In",
                        isLoading: state is SignInLoadingState,
                        onPressed: () {
                            context.read<AuthCubit>().signInWithEmailAndPassword();

                        },
                      );
                    },
                  ),

                  SizedBox(height: 15.h),

                  // Social icon
                  SocialIconAndSignup(
                    title: "Don't have an account?",
                    pageTitle: " Sign Up",

                    onTapGoogle: () {},
                    onTapSignup: () {
                      context.pushNamedAndRemoveUntil(Routes.signup);
                    },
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
