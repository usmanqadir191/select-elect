import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/politicians/add_a_politician/general_issues.dart';
import 'package:select_elect/utils/util.dart';

class PositionOnIssues extends StatelessWidget {
  const PositionOnIssues({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: customAppBar(
          title: AppTexts.positionOnIssues,
          centerTitle: false,
          scrollUnderElevation: 3.0,
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: MainButton(
                      title: AppTexts.addIssue,
                      isActive: true,
                      padding:
                          EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
                      titleStyle: AppTextStyle.bodyNormalBold
                          .copyWith(color: AppColors.background),
                      onTap: () {
                        Util.addNewPositionOnIssue();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ]),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: AppColors.background,
              child: const PositionOnIssuesGeneral(),
            ),
          ),
        ],
      ),
    );
  }
}
