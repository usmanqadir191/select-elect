import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/dashboard_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/screens/authentication/change_password.dart';
import 'package:select_elect/screens/authentication/forgot_password.dart';
import 'package:select_elect/screens/authentication/login_screen.dart';
import 'package:select_elect/screens/authentication/otp_screen.dart';
import 'package:select_elect/screens/authentication/sign_up.dart';
import 'package:select_elect/screens/botton_bar/bottom_bar.dart';
import 'package:select_elect/screens/home/home.dart';
import 'package:select_elect/screens/home/home_find_ballot/home_ballot_compare_result.dart';
import 'package:select_elect/screens/home/home_find_ballot/home_ballot_result.dart';
import 'package:select_elect/screens/home/home_newsfeed/comments_screen.dart';
import 'package:select_elect/screens/home_politician_profile/become_volunteer/politician_volunteer.dart';
import 'package:select_elect/screens/home/home_newsfeed/create_post_screen.dart';
import 'package:select_elect/screens/home/home_newsfeed/post_info_screen.dart';
import 'package:select_elect/screens/home_politician_profile/endorse/politician_endorse.dart';
import 'package:select_elect/screens/home_politician_profile/politician_compare/politician_profile_compare.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/politician_profile.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/politician_profile_states_user.dart';
import 'package:select_elect/screens/on_boarding/on_boarding.dart';
import 'package:select_elect/screens/splash/splash_screen.dart';

import 'package:select_elect/utils/keyboard_dismiss.dart';

const routeSplash = '/Splash';
const routeOnBoarding = '/onBoarding';
const routeLogin = '/login';
const routeHome = '/routeHome';
const routeOTP = '/routeOTP';
const routeSignUp = '/routeSignUp';
const routeDashboard = '/routeDashboard';
const routeHomeBallotResult = '/routeHomeBallotResult';
const routeHomePoliticianProfile = '/routeHomePoliticianProfile';
const routePoliticianProfileStats = '/routePoliticianProfileStateUser';
const routeHomeBallotCompareResult = '/routeHomeBallotCompareResult';
const routeBecomeVolunteer = '/routeBecomeVolunteer';
const routePostInfo = '/routePostInfo';
const routeCreatePost = '/routeCreatePost';
const routeCommentsScreen = '/routeCommentsScreen';
const routeForgotPassword = '/routeForgotPassword';
const routeChangePassword = '/ChangePassword';
const routeEndorse = '/routeEndorse';
const routeProfileCompare = '/routeProfileCompare';

class Routes {
  static final routes = [
    GetPage(
      name: routeSplash,
      page: () => const TKDismiss(SplashScreen()),
    ),
    GetPage(
        name: routeOnBoarding,
        page: () => const TKDismiss(OnBoarding()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(
              () => AuthenticationController());
        })),
    GetPage(
        name: routeLogin,
        page: () => TKDismiss(LoginScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(
              () => AuthenticationController());
        })),
    GetPage(
      name: routeHome,
      page: () => const TKDismiss(HomeScreen()),
    ),
    GetPage(
        name: routeOTP,
        page: () => const TKDismiss(EnterOTPScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(
              () => AuthenticationController());
        })),
    GetPage(
        name: routeSignUp,
        page: () => TKDismiss(SignUpScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(
              () => AuthenticationController());
        })),
    GetPage(
      name: routeHomeBallotResult,
      page: () => const TKDismiss(HomeBallotResult()),
    ),
    GetPage(
      name: routeHomePoliticianProfile,
      page: () => const TKDismiss(PoliticianProfile()),
    ),
    GetPage(
      name: routePoliticianProfileStats,
      page: () => const TKDismiss(PoliticianProfileStatesUser()),
    ),
    GetPage(
      name: routeHomeBallotCompareResult,
      page: () => const TKDismiss(HomeBallotCompareResult()),
    ),
    GetPage(
      name: routeBecomeVolunteer,
      page: () => const TKDismiss(PoliticianVolunteer()),
    ),
    GetPage(
        name: routeDashboard,
        page: () => const TKDismiss(BottomNavBar()),
        binding: BindingsBuilder(() {
          Get.lazyPut<DashboardController>(() => DashboardController());
          Get.lazyPut<HomeController>(() => HomeController());
        })),
    GetPage(
      name: routePostInfo,
      page: () => const TKDismiss((PostInfoScreen())),
    ),
    GetPage(
      name: routeCreatePost,
      page: () => const TKDismiss((CreatePostScreen())),
    ),
    GetPage(
        name: routeForgotPassword,
        page: () => TKDismiss(ForgotPassword()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(
              () => AuthenticationController());
        })),
    GetPage(
        name: routeChangePassword,
        page: () => TKDismiss(ChangePassword()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(
              () => AuthenticationController());
        })),
    GetPage(
      name: routeEndorse,
      page: () => const TKDismiss(PoliticianEndorse()),
    ),
    GetPage(
      name: routeProfileCompare,
      page: () => TKDismiss(HomePoliticianProfileCompare()),
    ),
    GetPage(
        name: routeCommentsScreen,
        page: () => const TKDismiss(CommentsScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<CommentsController>(() => CommentsController());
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
