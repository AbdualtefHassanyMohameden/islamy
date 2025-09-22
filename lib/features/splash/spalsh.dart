import 'dart:async';
import 'package:flutter/material.dart';
import 'package:islamy/core/resources/colors_manager.dart';
import 'package:islamy/resources/assets_manager.dart';
import 'package:islamy/routes_manager/routes_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    navigateToNext();
  }

  Future<void> navigateToNext() async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final bool seenOnBoarding = prefs.getBool("seenOnBoarding") ?? false;

    if (seenOnBoarding) {
      Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
    } else {
      Navigator.pushReplacementNamed(context, RoutesManager.onBoarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32.0),
          child: Column(
            children: [
              const Spacer(flex: 6),
              Image.asset(ImageAssets.splashLogo),
              const Spacer(flex: 4),
              Image.asset(ImageAssets.brandingImage),
            ],
          ),
        ),
      ),
    );
  }
}
