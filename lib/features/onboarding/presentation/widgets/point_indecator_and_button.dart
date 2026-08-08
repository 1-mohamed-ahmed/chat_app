import 'package:chat_app/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PointIndecatorAndButton extends StatefulWidget {
  final int currentPage;
  final PageController controller;
  const PointIndecatorAndButton({
    super.key,
    required this.controller,
    required this.currentPage,
  });

  @override
  State<PointIndecatorAndButton> createState() =>
      _PointIndecatorAndButtonState();
}

class _PointIndecatorAndButtonState extends State<PointIndecatorAndButton> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SmoothPageIndicator(
          controller: widget.controller, // PageController
          count: 3,
          effect: ExpandingDotsEffect(
            dotColor: Color(0xFF416682),
            activeDotColor: AppColor.buttonColor,
          ), // your preferred effect
          onDotClicked: (index) {},
        ),
        SizedBox(height: 20.h,),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.buttonColor,
            foregroundColor: AppColor.primaryColor,
            minimumSize: Size(300.w, 50.h)
          ),
          onPressed: () {
            widget.controller.nextPage(
              duration: Duration(milliseconds: 100),
              curve: Curves.linear,
            );
          },
          child: Text(
            widget.currentPage == 2 ? "Get Started" : "Next",
            style: TextStyle(fontSize: 18.sp),
          ),
        ),
      ],
    );
  }
}
