import 'package:chat_app/core/constants/app_color.dart';
import 'package:chat_app/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SocialIconAndSignup extends StatelessWidget {
  final void Function()? onTapGoogle;
  final void Function()? onTapFacebook;

  const SocialIconAndSignup({super.key, this.onTapGoogle, this.onTapFacebook});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          spacing: 15,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            socialIcon(
              image: Image.asset(
                AppImages.googleIcon,
                width: 38.w,
                height: 38.h,
              ),
              onTap: onTapGoogle,
            ),
            socialIcon(
              image: Image.asset(
                AppImages.facebookIcon,
                width: 38.w,
                height: 38.h,
              ),
              onTap: onTapFacebook,
            ),
          ],
        ),

        SizedBox(height: 25.h,),
        RichText(text: TextSpan(
          children: [
            TextSpan(text: "Do not have an account? ",style: TextStyle(color: Color(0xFFf2f2fa))),
            TextSpan(text: "Sign Up" , style: TextStyle(color: AppColor.buttonColor , fontSize: 16.sp)),
          ]
        ),)
      ],
    );
  }

  Widget socialIcon({required Image image, void Function()? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: 80.w,
        height: 60.h,
        decoration: BoxDecoration(
          color: Color(0xFF043245),
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(color: Color(0xFF416886)),
        ),

        child: Align(child: image),
      ),
    );
  }
}
