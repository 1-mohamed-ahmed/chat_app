import 'package:chat_app/features/auth/presentation/widget/auth_field_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginFields extends StatefulWidget {
  const LoginFields({super.key});

  @override
  State<LoginFields> createState() => _LoginFieldsState();
}

class _LoginFieldsState extends State<LoginFields> {
  bool obsecureText = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AuthFieldText(
          fieldTitle: "Email",
          hintText: "Enter Your Email",
          prefixIcon: Icon(Icons.email_outlined),
        ),

        SizedBox(height: 20.h),

        AuthFieldText(
          obscureText: obsecureText,
          fieldTitle: "password",
          hintText: "Enter Your password",
          prefixIcon: Icon(Icons.lock_outlined),
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                obsecureText = !obsecureText;
              });
            },
            icon: Icon(
              obsecureText ? Icons.visibility : Icons.visibility_off_outlined,
            ),
          ),
        ),

            SizedBox(height: 10.h,),

        // Forget Password
          Align(
            alignment: Alignment.centerLeft,
            child: InkWell(
              onTap: (){},
              child:Text("forget password ?",textAlign: TextAlign.left , style: TextStyle(
                color: Color.fromARGB(255, 126, 195, 209),
                fontSize: 18.sp
                ,
              ),),
            ),
          )


      ],
    );
  }
}
