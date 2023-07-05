import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/dashboard_controller.dart';
<<<<<<< HEAD
import 'package:select_elect/screens/select_elect/auth/login_screen.dart';
import 'package:select_elect/screens/select_elect/auth/otp_screen.dart';
import 'package:select_elect/screens/select_elect/auth/sign_up.dart';
import 'package:select_elect/screens/select_elect/botton_bar/bottom_bar.dart';
import 'package:select_elect/screens/select_elect/home/home.dart';
import 'package:select_elect/screens/select_elect/home/home_find_ballot/home_ballot_result.dart';
import 'package:select_elect/screens/select_elect/on_boarding/on_boarding.dart';
import 'package:select_elect/screens/select_elect/splash/splash_screen.dart';
=======
import 'package:select_elect/screens/auth/login_screen.dart';
import 'package:select_elect/screens/auth/otp_screen.dart';
import 'package:select_elect/screens/auth/sign_up.dart';
import 'package:select_elect/screens/botton_bar/bottom_bar.dart';
import 'package:select_elect/screens/home/home.dart';
import 'package:select_elect/screens/on_boarding/on_boarding.dart';
import 'package:select_elect/screens/splash/splash_screen.dart';
>>>>>>> pre_live
import 'package:select_elect/utils/keyboard_dismiss.dart';

const routeSplash = '/Splash';
const routeOnBoarding = '/onBoarding';
const routeLogin = '/login';
const routeHome = '/routeHome';
const routeOTP = '/routeOTP';
const routeSignUp = '/routeSignUp';
const routeDashboard = '/routeDashboard';
const routeHomeBallotResult = '/routeHomeBallotResult';

class Routes {
  static final routes = [
    GetPage(
      name: routeSplash,
      page: () => const TKDismiss(SplashScreen()),
    ),
    GetPage(
      name: routeOnBoarding,
      page: () => const TKDismiss(OnBoarding()),
    ),
    GetPage(
      name: routeLogin,
      page: () => const TKDismiss(LoginScreen()),
    ),
    GetPage(
      name: routeHome,
      page: () => const TKDismiss(HomeScreen()),
    ),
    GetPage(
      name: routeOTP,
      page: () => const TKDismiss(EnterOTPScreen()),
    ),
    GetPage(
      name: routeSignUp,
      page: () => const TKDismiss(SignUpScreen()),
    ),
    GetPage(
      name: routeHomeBallotResult,
      page: () => const TKDismiss(HomeBallotResult()),
    ),
    GetPage(
        name: routeDashboard,
        page: () => const TKDismiss(BottomNavBar()),
        binding: BindingsBuilder(() {
          Get.lazyPut<DashboardController>(() => DashboardController());
        })),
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
