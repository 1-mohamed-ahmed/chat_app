import 'package:chat_app/core/validation/email_validation.dart';
import 'package:chat_app/core/validation/name_validation.dart';
import 'package:chat_app/core/validation/password_validation.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat_app/features/auth/presentation/widget/auth_field_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupFields extends StatefulWidget {

  const SignupFields({super.key});

  @override
  State<SignupFields> createState() => _SignupFieldsState();
}

class _SignupFieldsState extends State<SignupFields> {
  bool obsecureText = true;
  bool obsecureTextConfirm = true;
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  late GlobalKey<FormState> formKey;

  @override
  void initState() {
    super.initState();
    nameController  = context.read<AuthCubit>().nameController ;
    emailController =  context.read<AuthCubit>().emailController ;
    passwordController = context.read<AuthCubit>().passwordController ;
    confirmPasswordController = context.read<AuthCubit>().confirmPasswordController ; 
    formKey = context.read<AuthCubit>().formKey ; 
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
      
          AuthFieldText(
            myController: nameController,
            validator: (value)=> NameValidation.name(value),
            labelText: "Name",
            prefixIcon: Icon(Icons.person_2_outlined),
          ),
          SizedBox(height: 10.h),
      
          AuthFieldText(
            myController: emailController,
            validator: (value)=> EmailValidation.email(value),
            labelText: "Email",
            prefixIcon: Icon(Icons.email_outlined),
          ),
      
          SizedBox(height: 10.h),
      
          AuthFieldText(
            myController:passwordController,
            validator: (value)=> PasswordValidation.passwordSignUp(value),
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
          SizedBox(height: 10.h),
      
          AuthFieldText(
            myController: confirmPasswordController,
            validator: (value)=>PasswordValidation.confirmPassword(value, passwordController.text) ,
            obscureText: obsecureTextConfirm,
            labelText: "Confirm password",
            prefixIcon: Icon(Icons.lock_outlined),
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  obsecureTextConfirm = !obsecureTextConfirm;
                });
              },
              icon: Icon(
                obsecureTextConfirm ? Icons.visibility : Icons.visibility_off_outlined,
              ),
            ),
          ),
      
          SizedBox(height: 10.h),
        ],
      ),
    );
  }
}
