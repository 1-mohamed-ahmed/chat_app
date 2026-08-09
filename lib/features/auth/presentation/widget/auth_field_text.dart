import 'package:chat_app/core/theme/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthFieldText extends StatelessWidget {
  final TextEditingController? myController;
  final String? Function(String?)? validator;
  final bool? obscureText;
  final String labelText;
  final Icon? prefixIcon;
  final IconButton? suffixIcon;
  const AuthFieldText({
    super.key,
    this.myController,
    this.validator,
    this.obscureText,
    required this.labelText,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        
        TextFormField(

          style: TextStyle(
            fontWeight: FontWeight.w600,
            
          ),

          controller: myController,
          validator: validator,
          obscureText: obscureText ?? false,
          decoration: InputDecoration(
            labelText: labelText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,

          ),
        ),
      ],
    );
  }
}
