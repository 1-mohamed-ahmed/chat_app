import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButton extends StatelessWidget {
  final void Function()? onPressed;
  final String title;
  final Color? backgroundColor;
  final bool? isLoading;
  const AppButton({
    super.key,
    this.onPressed,
    required this.title,
    this.backgroundColor,
    this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
        minimumSize: WidgetStateProperty.all(const Size(300, 50)),
      ),
      onPressed: onPressed,
      child: isLoading == true
          ? CircularProgressIndicator(
            color: Colors.white,
          )
          : Text(title, style: TextStyle(fontSize: 18.sp)),
    );
  }
}
