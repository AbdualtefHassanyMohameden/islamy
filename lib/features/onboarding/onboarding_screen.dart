import 'package:flutter/material.dart';
import 'package:islamy/core/cache/cache.dart';
import 'package:islamy/core/resources/colors_manager.dart';
import 'package:islamy/core/routes_manager/routes_manager.dart';
import 'package:islamy/core/resources/assets_manager.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> introData = [
    {
      "title": "Welcome To Islmi App",
      "subtitle": "",
      "image": ImageAssets.intro1,
    },
    {
      "title": "Welcome To Islami",
      "subtitle": "We Are Very Excited To Have You In Our\n Community",
      "image": ImageAssets.intro2,
    },
    {
      "title": "Reading the Quran",
      "subtitle": "Read, and your Lord is the Most Generous",
      "image": ImageAssets.intro3,
    },
    {
      "title": "Bearish",
      "subtitle": "Praise the name of your Lord, the Most\n High",
      "image": ImageAssets.intro4,
    },
    {
      "title": "Holy Quran Radio",
      "subtitle":
          "You can listen to the Holy Quran Radio \n through the application for free and easily",
      "image": ImageAssets.intro5,
    },
  ];

  void _nextPage() {
    if (_currentPage < introData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _finishOnBoarding() async {
    await CacheHelper.saveBool(CacheHelper.onBoardingKey, true);
    Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
  }

  Widget _buildPage(String image, String title, String subtitle) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 30),

          SizedBox(
            width: 291,
            height: 171,
            child: Image.asset(ImageAssets.islamiLogo, fit: BoxFit.contain),
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: 398,
            height: 415,
            child: Image.asset(image, fit: BoxFit.contain),
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: 398,
            height: 45,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: "JannaLT",
                fontWeight: FontWeight.w700,
                fontSize: 24,
                height: 1.0,
                color: ColorsManager.gold, 
              ),
            ),
          ),
          const SizedBox(height: 10),

          SizedBox(
            width: 398,
            height: 80,
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: "JannaLT",
                fontWeight: FontWeight.w400,
                fontSize: 16,
                height: 1.2,
                color: ColorsManager.gold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: introData.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return _buildPage(
                  introData[index]["image"]!,
                  introData[index]["title"]!,
                  introData[index]["subtitle"]!,
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _currentPage > 0
                    ? TextButton(
                        onPressed: _prevPage,
                        child: const Text(
                          "Back",
                          style: TextStyle(color: ColorsManager.gold),
                        ),
                      )
                    : const SizedBox(width: 50),

                
                Row(
                  children: List.generate(introData.length, (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: _currentPage == index ? 12 : 8,
                      height: _currentPage == index ? 12 : 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? ColorsManager.gold 
                            : ColorsManager.background, 
                        shape: BoxShape.circle,
                      ),
                    );
                  }),
                ),

                TextButton(
                  onPressed: () {
                    if (_currentPage == introData.length - 1) {
                      _finishOnBoarding();
                    } else {
                      _nextPage();
                    }
                  },
                  child: Text(
                    _currentPage == introData.length - 1 ? "Finish" : "Next",
                    style: const TextStyle(color: ColorsManager.gold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
