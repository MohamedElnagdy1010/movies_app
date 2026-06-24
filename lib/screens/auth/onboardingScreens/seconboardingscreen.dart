import 'package:flutter/material.dart';
import 'package:movies_app/common/gen/assets.gen.dart';
import 'package:movies_app/screens/auth/onboardingScreens/theirdonboardingscreen.dart';
import 'package:movies_app/screens/auth/onboardingScreens/widgets/onBoardingRouts.dart';

class Secondonboardingscreen extends StatelessWidget {
  const Secondonboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Background Image
          Positioned.fill(
            child: Image.asset(
            Assets.images.onboarding2.path,
              fit: BoxFit.cover,
            ),
          ),

          /// Dark Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Color(0xCC001E2D),
                    Color(0xFF001E2D),
                  ],
                ),
              ),
            ),
          ),

          /// Bottom Card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 320,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 30,
              ),
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  const Text(
                    "Discover Movies",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 20,
                      height: 1.4,
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    height: 65,
                    child: ElevatedButton(
                      onPressed: () {Navigator.push(
                          context,
                        OnBoardingRouts().createRoute(const Theirdonboardingscreen()),
                        );
                        
                        },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF4C400),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        "Next",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}