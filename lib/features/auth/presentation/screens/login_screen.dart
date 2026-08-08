import 'package:chat_app/core/constants/app_images.dart';
import 'package:chat_app/features/auth/presentation/widget/auth_field_text.dart';
import 'package:chat_app/features/auth/presentation/widget/button_and_or.dart';
import 'package:chat_app/features/auth/presentation/widget/login_fields.dart';
import 'package:chat_app/features/auth/presentation/widget/login_logo_and_text.dart';
import 'package:chat_app/features/auth/presentation/widget/social_icon_and_signup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obsecureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.loginBackground),
            fit: BoxFit.cover,
          ),
        ),

        child: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  SizedBox(height: 10.h),
                  const LoginLogoAndText(),
                  const LoginFields(),
                  SizedBox(height: 22.h),
                  ButtonAndOr(onPressed: () {}),
                  SizedBox(height: 22.h),
                  SocialIconAndSignup(onTapFacebook: () {}, onTapGoogle: () {}),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
