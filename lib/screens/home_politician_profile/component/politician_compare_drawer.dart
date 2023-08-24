import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

import '../../../utils/extra_function.dart';

class PoliticianCompareDrawer extends StatelessWidget {
  const PoliticianCompareDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WidgetSpacer(
              height: 60.h,
            ),
            Text(
              AppTexts.filter,
              style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: const SizedBox(),
              label: AppTexts.state,
              hintText: Text(
                AppTexts.egArizona,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: stats
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                homeController.filterState.value = value;
                homeController.update();
                return null;
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: const SizedBox(),
              label: AppTexts.position,
              hintText: Text(
                AppTexts.egPresident,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: positions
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
              onChanged: (dynamic value) {
                return "";
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.name,
              hintText: "",
              onSaved: (value) {},
              validator: (value) {
                return null;
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: const SizedBox(),
              label: AppTexts.party,
              hintText: Text(
                AppTexts.egDemocrats,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: party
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
              onChanged: (dynamic value) {
                return null;
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: const SizedBox(),
              label: AppTexts.year,
              hintText: Text(
                AppTexts.eg2024,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: years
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
                title: AppTexts.apply,
                isActive: homeController.filterState.isNotEmpty ? true : false,
                textColor: homeController.filterState.isNotEmpty
                    ? AppColors.white
                    : AppColors.generalOnDisabled,
                onTap: () {
                  //Get.toNamed(routeHomeBallotResult);
                },
              ),
            ),
          ],
        ),
      );
    });
  }
}
