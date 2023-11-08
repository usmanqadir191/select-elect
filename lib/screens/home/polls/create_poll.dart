import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';

class CreatePoll extends StatelessWidget {
  const CreatePoll({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: customAppBar(
          onLeadingTap: () {
            Get.back();
          },
          showBackButton: true,
          centerTitle: false,
          title: AppTexts.createPoll,
          elevation: 5,
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: MainButton(
                  onTap: () async {},
                  padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 6.w),
                  textColor: AppColors.white,
                  isActive: false,
                  titleStyle: AppTextStyle.bodySmallBold
                      .copyWith(color: AppColors.generalOnDisabled),
                  title: AppTexts.post),
            )
          ]),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [],
        ),
      ),
    );
  }
}
