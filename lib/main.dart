
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/common/routes.dart';
import 'package:movies_app/firebase_options.dart';
import 'package:movies_app/screens/auth/log&reg/forgetPassword.dart';
import 'package:movies_app/screens/auth/log&reg/login_screen.dart';
import 'package:movies_app/screens/auth/log&reg/register_screen.dart';
import 'package:movies_app/screens/auth/splash_screen.dart';
import 'package:movies_app/screens/views/details_screen/details_screen.dart';
import 'package:movies_app/screens/views/home_view.dart';


Future<void> main() async {
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      // theme: AppThemes.lightTheme,
      // darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.dark,
      routes: {
        AppRoutes.SplashScreen: (_) => SplashScreen(),
        AppRoutes.LoginScreen: (_) => LoginScreen(),
        AppRoutes.RegisterScreen: (_) => RegisterScreen(),
        AppRoutes.DetailsScreen: (context) {
          final movieId = ModalRoute.of(context)!.settings.arguments as int;

          return DetailsScreen(movieId: movieId);
        },
        AppRoutes.HomeView: (_) => HomeView(),
        AppRoutes.ForgetPassword: (_) => ForgetPasswordScreen(),
      },
      initialRoute: AppRoutes.SplashScreen,
    );
  }
}
