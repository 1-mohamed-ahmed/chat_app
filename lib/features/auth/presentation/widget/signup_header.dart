import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupHeader extends StatelessWidget {
  const SignupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            "Create Account",
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        ),
        SizedBox(height: 8.h),
        Center(
          child: Text(
            "Fill in your details to get started",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
