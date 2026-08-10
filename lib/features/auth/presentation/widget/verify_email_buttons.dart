import 'package:chat_app/core/theme/app_theme.dart';
import 'package:chat_app/core/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerifyEmailButtons extends StatelessWidget {
  final void Function()? emailVerifiedOnPressed;
  final void Function()? resendOnPressed;
  final bool? emailVerifiedloading;
  final bool resendEmailloading;
  const VerifyEmailButtons({
    super.key,
    this.emailVerifiedOnPressed,
    this.resendOnPressed,
    this.emailVerifiedloading, 
   required this.resendEmailloading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppButton(
          isLoading: emailVerifiedloading,
          onPressed: emailVerifiedOnPressed,
          title: 'I Verified My Email',
        ),

        SizedBox(height: 15.h),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(320.w, 52.h),
            backgroundColor: Colors.white,
            foregroundColor: AppTheme.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
              side: BorderSide(color: AppTheme.primaryColor, width: 1.5),
            ),
          ),
          onPressed: resendOnPressed,
          child: resendEmailloading ? CircularProgressIndicator(
            color: AppTheme.primaryColor,
          ) : Text(
            'Resend Verification Email',
            style: TextStyle(
              color: AppTheme.primaryColor,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
