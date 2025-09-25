import 'dart:math';
import 'package:flutter/material.dart';
import 'package:islamy_project/core/resources/color_manager.dart';
import '../../../core/resources/assets_manager.dart';

class SebhaTap extends StatefulWidget {
  const SebhaTap({super.key});

  @override
  State<SebhaTap> createState() => _SebhaTapState();
}

class _SebhaTapState extends State<SebhaTap>
    with SingleTickerProviderStateMixin {
  int counter = 0;
  int zekrIndex = 0;

  List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "لا إله إلا الله",
    "الله أكبر",
  ];    //list ofazkar

  String get zekr => azkar[zekrIndex];    //number index//

  void incrementCounter() {
    setState(() {
      counter++;
      if (counter == 33) {
        counter = 0;
        zekrIndex++;
             //
        if (zekrIndex >= azkar.length) {
          zekrIndex = 0;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetsImage.sebhaBack),
          fit: BoxFit.contain,
        ),
      ),
      child: Column(
        children: [
          SafeArea(child: Image.asset(AssetsImage.islamiLogo)),
          Image.asset(AssetsImage.sabihRabok),
          const SizedBox(height: 20),

          // السبحة//////
          GestureDetector(
            onTap: incrementCounter,  ///call  function   .////
            child: Stack(
              alignment: Alignment.center,
              children: [
                Transform.rotate(
                  angle: pi / 8, // ممكن تغيريها للفة بسيطة
                  child: Image.asset(
                    AssetsImage.sebhaBody,
                    fit: BoxFit.contain,
                  ),
                ),
                Center(
                  child: Column(
                  mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        zekr,
                        style: TextStyle(
                          color: ColorManager.white,
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                            decoration: TextDecoration.none
                        ),
                      ),
                       SizedBox(height: 20),
                      Text(
                        "$counter",
                        style: TextStyle(
                          color: ColorManager.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                            decoration: TextDecoration.none
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
