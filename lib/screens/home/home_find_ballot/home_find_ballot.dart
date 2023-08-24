import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/home/component/home_warning_msg.dart';
import 'package:select_elect/utils/extra_function.dart';

class HomeFindBallot extends StatelessWidget {
  const HomeFindBallot({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        id: "close_home_pop",
        builder: (
          homeController,
        ) {
          return Column(
            children: [
              if (homeController.isClose.isFalse)
                HomeWarningMSG(
                  showSecondaryText: true,
                  closeOnTap: () {
                    homeController.closeHomePopUp(true);
                  },
                ),
              WidgetSpacer(
                height: 12.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.findYourBallot,
                      style: AppTextStyle.headingH6,
                    ),
                    WidgetSpacer(
                      height: 24.h,
                    ),
                    CommonTextFieldNewWithLabel(
                      initialText: "Arizona,USA",
                      outerLabelText: AppTexts.location,
                      onSaved: (value) {},
                      validator: (value) {
                        ///TODO of address field validator
                        return null;
                      },
                      suffixSvg: AppAssets.marker,
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    CommonDropdownFormField(
                      label: AppTexts.yearOfElection,
                      // itemHeight: 0.h,
                      // buttonHeight: 0,
                      // padding: EdgeInsets.only(top: 12.h),
                      items: items
                          .map((String item) => DropdownMenuItem<String>(
                                value: item,
                                child: Text(
                                  item,
                                  style: AppTextStyle.bodyNormalRegular
                                      .copyWith(fontSize: 16.sp),
                                  // overflow: TextOverflow.ellipsis,
                                ),
                              ))
                          .toList(),
                      value: "2020",
                      onChanged: (dynamic value) {
                        return null;
                      },
                    ),
                    WidgetSpacer(
                      height: 24.h,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: MainButton(
                        title: "Search",
                        isActive: true,
                        titleStyle: AppTextStyle.bodyNormalBold.copyWith(
                            fontSize: 16.sp, color: AppColors.background),
                        onTap: () {
                          Get.toNamed(routeHomeBallotResult);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        });
  }
}
