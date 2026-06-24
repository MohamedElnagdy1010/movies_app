import 'package:flutter/material.dart';
import 'package:movies_app/common/routes.dart';
import 'package:movies_app/common/theme/app_themes.dart';
import 'package:movies_app/screens/auth/onboardingScreens/first_onboarding_screen.dart';

import 'package:movies_app/screens/auth/onboardingScreens/mainonbording.dart';

import 'package:movies_app/screens/auth/splash_screen.dart';
import 'package:movies_app/screens/views/details_screen/details_screen.dart';
import 'package:movies_app/screens/views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.dark,
      routes: {
        AppRoutes.SplashScreen: (_) => SplashScreen(),
        //   AppRoutes.LoginScreen: (_) => LoginScreen(),
        AppRoutes.Mainonbording: (_) => Mainonbording(),
        AppRoutes.DetailsScreen: (context) {
          final movieId = ModalRoute.of(context)!.settings.arguments as int;

          return DetailsScreen(movieId: movieId);
        },
        AppRoutes.HomeView: (_) => HomeView(),
        '/frist_onboarding': (_) => FirstOnBoardingScreen(),
        //  AppRoutes.ForgetPassword: (_) => ForgetPasswordScreen(),
      },
      initialRoute: AppRoutes.SplashScreen,
    );
  }
}
