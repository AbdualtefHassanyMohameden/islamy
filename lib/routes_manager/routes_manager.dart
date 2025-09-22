import 'package:flutter/material.dart';
import 'package:islamy/features/main_layout/main_layout.dart';
import 'package:islamy/features/splash/spalsh.dart';
import 'package:islamy/features/sura_details/sura_details_screen.dart';
import 'package:islamy/features/onboarding/onboarding_screen.dart'; 
class RoutesManager {
  static const String splash = "/splash";
  static const String onBoarding = "/onBoarding";
  static const String mainLayout = "/mainLayout";
  static const String suraDetails = "/suraDetails";

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const Splash(),
    onBoarding: (context) => const OnBoardingScreen(),  
    mainLayout: (context) =>  MainLayout(),
    suraDetails: (context) => const SuraDetailsScreen(),
  };
}
