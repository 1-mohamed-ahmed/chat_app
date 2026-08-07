import 'package:chat_app/core/constants/app_images.dart';
import 'package:chat_app/features/onboarding/presentation/widgets/onboarding_image_and_desc.dart';
import 'package:chat_app/features/onboarding/presentation/widgets/point_indecator_and_button.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController controller = PageController();
  int currentPage = 0;
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              OnboardingImageAndDesc(
                onPageChanged: (val) {
                  setState(() {
                    currentPage = val;
                  });
                },
                currentIndex: currentPage,
                controller: controller,
                onboardingImagePath: [
                  AppImages.onboarding1,
                  AppImages.onboarding2,
                  AppImages.onboarding3,
                ],
                title: [
                  "Chat anytime, anywhere",
                  "Your space in your dream",
                  "Perfect chat solution",
                ],
                description: [
                  "passing of any information on any screen, any device instantly is made simple at its sublime",
                  "A lag-free video chat connection between your users is easy and much everywhere on any device",
                  "Your space in your dream",
                ],
              ),

              PointIndecatorAndButton(
                controller: controller,
                currentPage: currentPage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
