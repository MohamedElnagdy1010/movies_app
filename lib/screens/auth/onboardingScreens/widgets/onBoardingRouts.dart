import 'package:flutter/material.dart';

class OnBoardingRouts {
  Route<void> createRoute(Widget nextScreen) {
    return PageRouteBuilder(
      transitionDuration: const Duration(seconds: 3),
      reverseTransitionDuration: const Duration(seconds: 3),

      pageBuilder: (context, animation, secondaryAnimation) => nextScreen,

      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutBack;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }


}
