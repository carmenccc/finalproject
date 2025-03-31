import 'package:flutter/material.dart';
import 'dart:async';

import 'package:finalproject/core/app_colors.dart';
import 'package:finalproject/core/app_theme.dart';
import 'dart:math';

//Splash Screen
class SplashScreen extends StatefulWidget {
  @override
  SplashScreenState createState() => SplashScreenState();
}

//ticker object is used to ensure that animation images move frame by frame
class SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    Timer(Duration(seconds: 3), () {
      Navigator.pushNamed(context, "/");
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            return Transform.rotate(
              angle: controller.value * 2 * pi, //pi from the math library
              child: child,
            );
          },
          child:
              Image.asset("assets/images/app_logo_cookingPot.png", width: 100),
        ),
      ),
    );
  }
}
