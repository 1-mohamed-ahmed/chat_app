import 'package:chat_app/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthFieldText extends StatelessWidget {
  final String fieldTitle;
  final TextEditingController? myController;
  final String? Function(String?)? validator;
  final bool? obscureText;
  final String hintText;
  final Icon? prefixIcon;
  final IconButton? suffixIcon;
  const AuthFieldText({
    super.key,
    required this.fieldTitle,
    this.myController,
    this.validator,
    this.obscureText,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            fieldTitle,
            textAlign: TextAlign.left,
            style: TextStyle(color: Colors.white, fontSize: 20.sp),
          ),
        ),
        SizedBox(height: 8.h,),
        Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow( color: Colors.black.withOpacity(0.1),
        blurRadius: 10,
        spreadRadius: 1,
        offset: const Offset(0, 4),)
            ]
          ),
          child: TextFormField(
                style: TextStyle(
                  color: AppColor.buttonColor,
                  fontSize: 17.sp,
                ),

            cursorColor: AppColor.buttonColor,
            controller: myController,
            validator: validator,
            obscureText: obscureText ?? false,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric( vertical: 17 ,horizontal: 15 ),
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.black54),
          
              prefixIcon: prefixIcon,
              prefixIconColor: AppColor.buttonColor,
              suffixIcon: suffixIcon,
              suffixIconColor: Colors.grey,
          
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(color: AppColor.buttonColor, width: 1.w),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(color: AppColor.buttonColor, width: 1.w),
              ),
              enabled: true,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(color: AppColor.buttonColor, width: 1.w),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(color: AppColor.buttonColor, width: 1.w  ),
              )
            ),
          ),
        ),
      ],
    );
  }
}
