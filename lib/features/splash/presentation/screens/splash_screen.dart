import 'package:chat_app/core/di/service_locator.dart';
import 'package:chat_app/core/helper/extentions.dart';
import 'package:chat_app/core/routes/routes.dart';
import 'package:chat_app/core/theme/app_theme.dart';
import 'package:chat_app/features/auth/data/dataService/firebase_service.dart';
import 'package:chat_app/features/splash/presentation/widgets/splash_center_logo.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:chat_app/main.dart';
import 'package:firebase_core/firebase_core.dart' hide FirebaseService;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  Future<void> _startApp() async {
    
  // close the animation
    await _animationController.forward();

// determinnation the next page 
    if (!mounted) return;
    final firebaseService = getIt<FirebaseService>();
    final user = await firebaseService.getCurrentUser();
    if (!mounted) return;
    if (user == null) {
      context.pushReplacementNamed(Routes.login);
      return;
    }
    if (!user.emailVerified) {
      context.pushReplacementNamed(Routes.login);
      return;
    }
    if (user.emailVerified) {
      context.pushReplacementNamed(Routes.homeScreen);
      return;
    }
  }

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1300),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _animationController.forward();
    // this function check Auth to determin new destination
    _startApp();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, build) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SplashCenterLogo(),
                    SizedBox(height: 30.h),
                    Text(
                      "Chat App",
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    SizedBox(height: 17.h),
                    Text(
                      "Connect With friends instantly",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),

                    SizedBox(height: 30.h),
                    CircularProgressIndicator(
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
