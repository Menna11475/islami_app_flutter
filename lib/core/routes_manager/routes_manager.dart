import 'package:flutter/cupertino.dart';
import 'package:islamy_project/feature/main_layout/main_layout.dart';
import 'package:islamy_project/feature/splash/splash_screen.dart';
import '../../feature/Onboarding/onboarding_screen.dart';
import '../../feature/main_layout/sebha/sebha_tap.dart';
import '../../feature/sura_details/sura_details.dart';

class RoutesManager{
  static const String splash="/splash";
  static const String onBoarding="/onBoarding";
  static const String mainLayOut="/mainLayOut";
  static const String suraDetails="/suraDetails";
  static const String sebhaTap="/SebhaTap";





  static Map<String,WidgetBuilder>routes={
    onBoarding:(context)=>OnboardingScreen(),
    splash:(context)=>SplashScreen(),
    mainLayOut:(context)=>MainLayout(),
    suraDetails:(context)=>SuraDetails(),
    sebhaTap:(context)=>SebhaTap(),

};


}
