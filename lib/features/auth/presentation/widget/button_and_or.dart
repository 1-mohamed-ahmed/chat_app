import 'package:chat_app/core/theme/app_theme.dart';
import 'package:chat_app/core/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonAndOr extends StatelessWidget {
  final Function()? onPressed;
  final String title;
  final String titleButton;
  final bool? isLoading;
  const ButtonAndOr({
    super.key,
    this.onPressed,
    required this.title,
    required this.titleButton,
    this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppButton(
          title: titleButton,
          onPressed: onPressed,
          isLoading: isLoading,
        ),
        SizedBox(height: 20.h),
        Row(
          children: [
            Expanded(
              child: Divider(color: AppTheme.primaryColor, thickness: 1),
            ),
            Text(
              title,
              style:Theme.of(context).textTheme.bodyLarge,
            ),
            Expanded(
              child: Divider(color: AppTheme.primaryColor, thickness: 1),
            ),
          ],
        ),
      ],
    );
  }
}
