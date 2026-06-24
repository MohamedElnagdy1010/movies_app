import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:movies_app/common/gen/assets.gen.dart';
import 'package:movies_app/common/routes.dart';
import 'package:movies_app/screens/auth/onboardingScreens/mainonbording.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool animate = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          animate = true;
        });
      }
    });

    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.LoginScreen);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              AnimatedContainer(
                width: animate ? 280 : 0,
                duration: const Duration(seconds: 4),
                curve: Curves.easeOutCubic,
                child: Lottie.asset(Assets.lottis.mooviz.path),
              ),
              const SizedBox(height: 40),
              AnimatedContainer(
                width: animate ? 220 : 0,
                duration: const Duration(seconds: 5),
                curve: Curves.easeOutCubic,
                child: Assets.images.routelogo.image(),
              ),
              const Spacer(),
              Text(
                "Supervised by Mohamed Elnagdy",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
