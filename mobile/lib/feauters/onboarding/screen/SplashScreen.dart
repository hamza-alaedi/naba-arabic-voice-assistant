import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:flutter/material.dart';

import '../../../Constants.dart';
import 'WelcomeScreen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({Key? key}) : super(key: key);
  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FlutterSplashScreen.gif(
        backgroundColor: AppColors.primary,
        gifPath: 'images/Logo.png',
        gifWidth: 269,
        gifHeight: 474,
        nextScreen: WelcomeScreen(),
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
