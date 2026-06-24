import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/common/gen/assets.gen.dart';
import 'package:movies_app/screens/views/home_view.dart';
import 'package:movies_app/widgets/custom_OutlinedButton.dart';
import 'package:movies_app/widgets/custom_filled_button.dart';
import 'package:movies_app/screens/auth/onboardingScreens/first_onboarding_screen.dart';
import 'package:movies_app/screens/auth/onboardingScreens/second_boarding_screen.dart';
import 'package:movies_app/screens/auth/onboardingScreens/third_onboarding_screen.dart';
import 'package:movies_app/screens/auth/onboardingScreens/fourth_onboarding_screen.dart';
import 'package:movies_app/screens/auth/onboardingScreens/fifth_onboarding_screen.dart';
import 'package:movies_app/screens/auth/onboardingScreens/sixth_onboarding_screen.dart';

class Mainonbording extends StatefulWidget {
  const Mainonbording({super.key});
  static const String routeName = "/Mainonbording";
  @override
  State<Mainonbording> createState() => _MainonbordingState();
}

class _MainonbordingState extends State<Mainonbording> {
  int currentPage = 0;
  PageController controller = PageController();
  int isSateboarding = 0;
  @override
  Widget build(BuildContext context) {
    List<Widget> Bordingviews = [
      FirstOnBoardingScreen(),
      SecondOnBoardingScreen(),
      ThirdOnBoardingScreen(),
      FourthOnBoardingScreen(),
      FifthOnBoardingScreen(),
      SixthOnBoardingScreen(),
    ];

    ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
          if (currentPage != 0)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: SizedBox(
                width: 100,
                child: CustomOutlinedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, HomeView.routeName);
                  },
                  child: Text(
                    "Skip",
                    style: theme.textTheme.titleSmall!.copyWith(
                      color: theme.hintColor,
                    ),
                  ),
                ),
              ),
            ),
        ],

        title: Center(child: Assets.images.playVedio.image(width: 150)),
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              physics: NeverScrollableScrollPhysics(),
              scrollDirection: Axis.horizontal,
              controller: controller,
              itemCount: Bordingviews.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Bordingviews[index];
              },
            ),
          ),

          //         CustomFilledButton(
          //   text: currentPage ==0?"Let’s start":Bordingviews.length - 1?"Get started":"Next",
          //   onPressed: () {
          //     if (currentPage < Bordingviews.length - 1) {
          //       controller.nextPage(
          //         duration: Duration(milliseconds: 300),
          //         curve: Curves.easeInOut,
          //       );
          //     } else {
          //       Navigator.pushReplacementNamed(
          //         context,
          //         Homescreen.routeName,
          //       );
          //     }
          //   },
          // ),
          CustomFilledButton(
            text: currentPage == 0
                ? "Let’s start"
                : currentPage == Bordingviews.length - 1
                ? "Get started"
                : "Next",
            onPressed: () {
              if (currentPage < Bordingviews.length - 1) {
                controller.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              } else {
                Navigator.pushReplacementNamed(context, HomeView.routeName);
              }
            },
          ),

          Gap(20),
        ],
      ),
    );
  }
}
