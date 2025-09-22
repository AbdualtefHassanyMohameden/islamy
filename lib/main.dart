import 'package:flutter/material.dart';
import 'package:islamy/core/cache/cache.dart';
import 'package:islamy/routes_manager/routes_manager.dart';
import 'package:islamy/theme/theme_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CacheHelper.init();

  final seenOnBoarding = CacheHelper.getBool("seenOnBoarding") ?? false;

  runApp(IslamiApp(seenOnBoarding: seenOnBoarding));
}
class IslamiApp extends StatelessWidget {
  final bool seenOnBoarding;

  const IslamiApp({super.key, required this.seenOnBoarding});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: RoutesManager.routes,
      initialRoute: seenOnBoarding
          ? RoutesManager.mainLayout
          : RoutesManager.splash,
      theme: ThemeManager.light,
      themeMode: ThemeMode.light,
    );
  }
}
