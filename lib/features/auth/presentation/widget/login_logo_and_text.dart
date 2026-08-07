import 'package:chat_app/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginLogoAndText extends StatelessWidget {
  const LoginLogoAndText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.center,
          child: SizedBox(
            width: 250.w,
            height: 140.w,
            child: Image.asset(AppImages.loginLogo, fit: BoxFit.cover),
          ),
        ),
        Text(
          "sign in to connect",
          style: TextStyle(
            color: const Color.fromARGB(255, 204, 204, 204),
            fontSize: 21.sp,
          ),
        ),
      ],
    );
  }
}
