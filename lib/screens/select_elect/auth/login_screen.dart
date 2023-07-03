import 'package:flutter/material.dart';
import 'package:select_elect/configs/size_config.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/app_bars/custom_app_bar.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SizedBox(
          height: SizeConfig.screenHeight,
          width: SizeConfig.screenWidth,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CustomAppBar(
                showLeading: true,
              ),
              size12sp,
              const Expanded(
                  child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [],
              ))
            ],
          ),
        ),
      ),
    );
  }
}
