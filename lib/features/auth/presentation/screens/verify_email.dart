import 'package:chat_app/core/helper/extentions.dart';
import 'package:chat_app/core/routes/routes.dart';
import 'package:chat_app/core/theme/app_theme.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widget/verify_email_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80.h,
        title: const Text('Verify Email'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is VerifySuccess) {
              showTopSnackBar(
                Overlay.of(context),
                CustomSnackBar.success(message: "Email verified successfully!"),
              );
              context.pushNamedAndRemoveUntil(Routes.homeScreen);
            }

            if (state is VerifyFailure) {
              showTopSnackBar(
                Overlay.of(context),
                CustomSnackBar.error(message: state.message),
              );
            }
            if (state is ResendEmailSuccess) {
              showTopSnackBar(
                Overlay.of(context),
                CustomSnackBar.success(message: "Verification email resent successfully"),
              );
            }

            if (state is ResendEmailFailure) {
              showTopSnackBar(
                Overlay.of(context),
                CustomSnackBar.error(message: state.message),
              );
            }
          },
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 110.w,
                  height: 110.h,
                  decoration: BoxDecoration(
                    color: AppTheme.iconBackColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.mark_email_unread_outlined,
                    size: 55.sp,
                    color: AppTheme.primaryColor,
                  ),
                ),

                SizedBox(height: 35.h),

                Text(
                  'Verify your email',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 15.h),

                Text(
                  'We sent a verification link to your email address. '
                  'Please check your inbox and verify your email.',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 40.h),

                VerifyEmailButtons(
                  emailVerifiedOnPressed: (){
                    context.read<AuthCubit>().verifyEmail();
                  },
                  emailVerifiedloading:state is VerifyLoadingState ,
                  resendEmailloading: state is ResendEmailLoading,
                  resendOnPressed: (){
                    context.read<AuthCubit>().resendEmailToVerified();
                  },
                ),

              ],
            );
          },
        ),
      ),
    );
  }
}
