import 'package:flutter/material.dart';
import 'package:islamy_project/core/routes_manager/routes_manager.dart';
import '../../core/resources/assets_manager.dart';
import '../../core/resources/color_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
//function navigate///
  void navigate(){
    Future.delayed(Duration(seconds: 2),(){
      Navigator.pushReplacementNamed(context, RoutesManager.onBoarding);
    }

    );
  }
  @override
  void initState() {
    super.initState();
    navigate();

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.blak,

      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Column(
            children: [
              Spacer(flex:4),
              Image.asset(AssetsImage.splashLogo),
              Spacer(flex:3),
              Image.asset(AssetsImage.brandingImage),
            ],
          ),
        ),
      ) ,
    );
  }
}
