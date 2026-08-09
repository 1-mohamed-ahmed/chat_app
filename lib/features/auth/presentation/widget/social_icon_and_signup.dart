import 'package:chat_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SocialIconAndSignup extends StatelessWidget {
  final void Function()? onTapGoogle;
  final String title;
  final String pageTitle;
  final void Function()? onTapSignup;

  const SocialIconAndSignup({
    super.key,
    this.onTapGoogle,
    this.onTapSignup,
    required this.title,
    required this.pageTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 25.h),
        InkWell(
          onTap: onTapSignup,
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: title,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                TextSpan(
                  text: pageTitle,
                  style: TextStyle(
                    color: AppTheme.primaryColor,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
