import 'package:chat_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashCenterLogo extends StatelessWidget {
  final double? width ;
  final double ?height ;
  final Color? background;
  final Color? iconColor;
  const SplashCenterLogo({super.key, this.width, this.height, this.background, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:width ??120.w ,
      height: height ?? 120.h,
      decoration: BoxDecoration(
        color: background ??  Colors.white,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Icon(
        Icons.chat_bubble_rounded,
        size: 60,
        color:iconColor ??  AppTheme.primaryColor,
      ),
    );
  }
}
