import 'package:chat_app/core/theme/app_theme.dart';
import 'package:chat_app/features/splash/presentation/widgets/splash_center_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginLogoAndText extends StatelessWidget {
  const LoginLogoAndText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // logo
        Center(
          child: SplashCenterLogo(
            background: AppTheme.primaryColor,
            height: 90.h,
            width: 90.w,
            iconColor: Colors.white,
          ),
        ),
        SizedBox(height: 25.h),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Welcoem Back!",
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        ),

        SizedBox(height: 10.h),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "sign in to continue chatting with friends & family",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
