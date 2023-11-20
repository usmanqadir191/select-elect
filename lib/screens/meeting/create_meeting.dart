import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';

class CreateMeeting extends StatelessWidget {
  const CreateMeeting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(actions: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: MainButton(
              onTap: () async {
                // await vendorController.createNewProductApi();
              },
              padding: EdgeInsets.only(bottom: 3.h, left: 6.w, right: 6.w),
              textColor: AppColors.white,
              isActive: true,
              title: AppTexts.next),
        ),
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
