import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';

class ProfileLoadingShimmerEffect extends StatelessWidget {
  const ProfileLoadingShimmerEffect({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height,
      width: Get.width,
      decoration: const BoxDecoration(color: AppColors.white),
    );
  }
}
