import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../../constants/constants.dart';

class JobEducationExperience extends StatelessWidget {
  final bool? showActions;
  final String heading;
  final String data;
  final Function()? removeOnTap;
  final Function()? editOnTap;

  const JobEducationExperience(
      {super.key,
      this.showActions,
      this.removeOnTap,
      this.editOnTap,
      required this.heading,
      required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(kBorderRadius8),
          border: Border.all(color: AppColors.generalTertiary)),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      heading,
                      style: AppTextStyle.bodyNormalMedium.copyWith(fontSize: 16.sp),
                    ),
                    WidgetSpacer(
                      height: 4.h,
                    ),
                    Text(
                      data,
                      style: AppTextStyle.captionRegular
                          .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (showActions == true)
            Container(
              margin: EdgeInsets.only(top: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextButtonWidget(
                    onTap: removeOnTap,
                    label: AppTexts.remove,
                    color: AppColors.statesError500,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  TextButtonWidget(
                    onTap: editOnTap,
                    label: AppTexts.edit,
                    color: AppColors.primary,
                  )
                ],
              ),
            )
        ],
      ),
    );
  }
}
