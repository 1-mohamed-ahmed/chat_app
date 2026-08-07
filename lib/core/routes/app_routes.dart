import 'package:chat_app/core/routes/routes.dart';
import 'package:chat_app/features/auth/presentation/screens/login_screen.dart';
import 'package:chat_app/features/home/home_screen.dart';
import 'package:chat_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {

  static String initialRoute = Routes.onboarding;

 static  Route onGenerateRoute(RouteSettings settings){
    switch (settings.name){
      case Routes.onboarding:
        return MaterialPageRoute(builder: (_)=>OnboardingScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_)=>LoginScreen());
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_)=>HomeScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }

}