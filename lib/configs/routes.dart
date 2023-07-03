import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/screens/select_elect/splash/splash_screen.dart';
import 'package:select_elect/utils/keyboard_dismiss.dart';

const routeSplash = '/Splash';


class Routes {
  static final routes = [
    GetPage(
      name: routeSplash,
      page: () => const TKDismiss(SplashScreen()),
    ),
  ];
}

// Tap Keyboard dismiss
class TKDismiss extends StatelessWidget {
  const TKDismiss(this.child, {Key? key}) : super(key: key);
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return KeyboardDismissOnTap(child: child);
  }
}