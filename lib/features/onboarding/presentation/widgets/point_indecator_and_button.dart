import 'package:chat_app/core/constants/app_color.dart';
import 'package:chat_app/core/helper/extentions.dart';
import 'package:chat_app/core/routes/routes.dart';
import 'package:chat_app/core/widget/app_button.dart';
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



          AppButton(title: widget.currentPage == 2 ? "Get Started" : "Next", onPressed: () {
            widget.controller.nextPage(
              duration: Duration(milliseconds: 100),
              curve: Curves.linear,
            );

            if(widget.currentPage == 2){
              context.pushNamed(Routes.login);
            }


          },),


        
      ],
    );
  }
}
