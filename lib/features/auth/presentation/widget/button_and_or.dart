import 'package:chat_app/core/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonAndOr extends StatelessWidget {
  final Function()? onPressed;
  const ButtonAndOr({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppButton(title: "SIGN IN", onPressed: onPressed),
        SizedBox(height: 20.h),
        Row(
          children: [
            Expanded(
              child: Divider(
                color: Color.fromARGB(255, 65, 104, 134),

                thickness: 2.5,
              ),
            ),
            Text(
              " Or Sign in with ",
              style: TextStyle(color: Colors.white, fontSize: 17.sp),
            ),
            Expanded(
              child: Divider(
                color: Color(0xFF416886),

                thickness: 2.5,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
