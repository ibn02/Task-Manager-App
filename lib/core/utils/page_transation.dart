import 'package:flutter/material.dart';

class PageTransitions {
  static Route createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,

      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;

        const curve = Curves.easeInOutCubic;

        final slideAnimation = Tween<Offset>(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve)).animate(animation);

        final fadeAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(parent: animation, curve: curve));

        return SlideTransition(
          position: slideAnimation,
          child: FadeTransition(opacity: fadeAnimation, child: child),
        );
      },

      transitionDuration: const Duration(milliseconds: 450),
    );
  }
}
