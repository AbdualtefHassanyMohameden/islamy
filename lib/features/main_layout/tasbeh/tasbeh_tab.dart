import 'package:flutter/material.dart';

class TasbehTab extends StatefulWidget {
  const TasbehTab({super.key});

  @override
  State<TasbehTab> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<TasbehTab> {
  int counter = 0;
  String zekr = "سبحان الله";
  double rotationAngle = 0;

  void incrementCounter() {
    setState(() {
      counter++;
      rotationAngle += 1 / 33;

      if (counter % 33 == 0) {
        if (zekr == "سبحان الله") {
          zekr = "الحمد لله";
        } else if (zekr == "الحمد لله") {
          zekr = "الله أكبر";
        } else {
          zekr = "سبحان الله";
        }
        counter = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/images/taj-mahal-agra-india 1.png",
            fit: BoxFit.cover,
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromRGBO(32, 32, 32, 0.7),
                  Color(0xFF202020),
                ],
              ),
            ),
          ),
          Stack(
            children: [
              Positioned(
                top: 30,
                left: 70,
                child: SizedBox(
                  width: 291,
                  height: 171,
                  child: Image.asset(
                    "assets/images/islami_logo.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Positioned(
                top: 217,
                left: 58,
                child: SizedBox(
                  width: 316,
                  height: 67,
                  child: const Text(
                    "سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "Janna LT",
                      fontWeight: FontWeight.w700,
                      fontSize: 36,
                      height: 1.0,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 379, // تعديل موقع الحبات
                left: 26,
                child: SizedBox(
                  width: 378.99995481967926,
                  height: 380.9999545812607,
                  child: GestureDetector(
                    onTap: incrementCounter,
                    child: Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        AnimatedRotation(
                          turns: rotationAngle,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          child: Image.asset(
                            "assets/images/SebhaBody 1.png",
                            width: 378.99995481967926,
                            height: 380.9999545812607,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              zekr,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "$counter",
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.amber,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // تعديل موقع اليد
              Positioned(
                top: 300, // الحفاظ على الموقع
                left: 208, // تعديل الموقع
                child: SizedBox(
                  width: 73,
                  height: 86,
                  child: Image.asset(
                    "assets/images/Mask group.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}