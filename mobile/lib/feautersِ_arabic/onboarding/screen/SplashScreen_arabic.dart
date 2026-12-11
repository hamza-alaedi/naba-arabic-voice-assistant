import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:flutter/material.dart';

import '../../../Constants.dart';
import 'WelcomeScreen_arabic.dart';

class SplashscreenArabic extends StatefulWidget {
  const SplashscreenArabic({Key? key}) : super(key: key);
  @override
  State<SplashscreenArabic> createState() => _SplashscreenArabicState();
}

class _SplashscreenArabicState extends State<SplashscreenArabic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FlutterSplashScreen.gif(
        backgroundColor: AppColors.primary,
        gifPath: 'images/Logo.png',
        gifWidth: 269,
        gifHeight: 474,
        nextScreen: WelcomeScreenArabic(),
        duration: const Duration(seconds: 5), // Extend duration for debugging
        onInit: () {
          debugPrint("onInit");
        },
        onEnd: () {
          debugPrint("onEnd");
        },
      ),
    );
  }
}
