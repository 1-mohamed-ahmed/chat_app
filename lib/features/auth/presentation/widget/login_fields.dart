import 'package:chat_app/core/validation/email_validation.dart';
import 'package:chat_app/core/validation/password_validation.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat_app/features/auth/presentation/widget/auth_field_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginFields extends StatefulWidget {
  const LoginFields({super.key});

  @override
  State<LoginFields> createState() => _LoginFieldsState();
}

class _LoginFieldsState extends State<LoginFields> {
  bool obsecureText = true;

  late TextEditingController passwordController;
  late TextEditingController emailController;
  late GlobalKey<FormState> formKey;

  @override
  void initState() {
    super.initState();
    passwordController = context.read<AuthCubit>().passwordController;
    emailController = context.read<AuthCubit>().emailController;
    formKey = context.read<AuthCubit>().formKey;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          AuthFieldText(
            validator: (value) => EmailValidation.email(value),
            myController: emailController,
            labelText: "Email",
            prefixIcon: Icon(Icons.email_outlined),
          ),
      
          SizedBox(height: 20.h),
      
          AuthFieldText(
            validator: (value) => PasswordValidation.passwordSignIn(value),
            myController: passwordController,
            obscureText: obsecureText,
            labelText: "Password",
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
        ],
      ),
    );
  }
}
