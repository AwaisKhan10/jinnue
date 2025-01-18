import 'package:flutter/material.dart';
import 'package:jiinue/screens/auth/sign_up/sign_up_screen.dart';
import 'package:jiinue/screens/onbording/onboarding.dart';
import 'package:jiinue/screens/privacy_policy.dart';
import 'package:jiinue/screens/terms_of_services.dart';
import 'package:jiinue/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onBoardingScreen = '/onBoardingScreen';
  static const String signup = '/signup';
  static const String privacyPolicy = '/privacyPolicy';
  static const String termsAndUse = '/termsAndUse';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (context) => SplashScreen(),
      onBoardingScreen: (context) => OnBoardingScreen(),
      signup: (context) => SignUpScreen(),
      privacyPolicy: (context) => PrivacyPolicy(),
      termsAndUse: (context) => TermsOfServices(),
      // Add more routes here as per your app requirements
    };
  }
}
