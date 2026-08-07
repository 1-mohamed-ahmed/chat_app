import 'package:chat_app/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingImageAndDesc extends StatefulWidget {
  final int currentIndex;
  final PageController controller;
  final List<String> description;
  final List<String> title;
  final List<String> onboardingImagePath;
  final void Function(int)? onPageChanged;
  const OnboardingImageAndDesc({
    super.key,
    required this.onboardingImagePath,
    required this.description,
    required this.title,
    required this.controller,
    required this.onPageChanged,
    required this.currentIndex,
  });

  @override
  State<OnboardingImageAndDesc> createState() => _OnboardingImageAndDescState();
}

class _OnboardingImageAndDescState extends State<OnboardingImageAndDesc> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            SizedBox(
              height: 600.h,
              child: PageView.builder(
                controller: widget.controller,
                itemCount: widget.onboardingImagePath.length,
                onPageChanged: widget.onPageChanged,

                itemBuilder: (context, index) {
                  if (index > 0) {
                    isVisible = true;
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 10.h),
                      Image.asset(
                        widget.onboardingImagePath[index],
                        fit: BoxFit.cover,
                      ),
                      SizedBox(height: 13.h),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          widget.title[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColor.textColor,
                            fontSize: 22.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                          width: 250.w,
                          child: Text(
                            widget.description[index],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColor.textColor,
                              fontSize: 15.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            Visibility(
              visible: widget.currentIndex > 0,

              child: Positioned(
                top: 2.h,
                left: 2.w,
                child: TextButton(
                  onPressed: () {},
                  child: Row(
                    // spacing: 6,
                    children: [
                      IconButton(
                        onPressed: () {
                          widget.controller.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      Text(
                        "Back",
                        style: TextStyle(color: Colors.white, fontSize: 17.sp),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
