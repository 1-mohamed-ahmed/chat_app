import 'package:chat_app/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButton extends StatelessWidget {
  final void Function()? onPressed;
  final String title;
  const AppButton({super.key, this.onPressed, required this.title});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.buttonColor,
            foregroundColor: AppColor.primaryColor,
            minimumSize: Size(300.w, 50.h)
          ),
          onPressed: onPressed,
          child: Text(
            title,
            style: TextStyle(fontSize: 18.sp),
          ),
        );
  }
}