import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/model/local/local_compare_filters_model.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

import '../../../utils/extra_function.dart';

class PoliticianCompareDrawer extends StatelessWidget {
  final bool? fromBallot;

  const PoliticianCompareDrawer({super.key, this.fromBallot = false});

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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppTexts.filter,
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
                TextButton(
                    onPressed: () {
                      homeController.localCompareFilters = LocalCompareFiltersModel();
                      homeController.comparePoliticiansListing = null;
                      homeController.update();
                      Get.back();
                      homeController.getPoliticiansToCompare(homeController.localCompareFilters);
                    },
                    child: Text(
                      AppTexts.clearAll,
                      style: AppTextStyle.bodySmallBold.copyWith(color: AppColors.secondary),
                    )),
              ],
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: const SizedBox(),
              label: AppTexts.state,
              value: homeController.localCompareFilters.stateId != null
                  ? Get.find<AppConfigController>()
                      .getStateObjectFromId(homeController.localCompareFilters.stateId!)
                  : null,
              hintText: Text(
                AppTexts.egArizona,
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: Get.find<AppConfigController>()
                  .states
                  .map((GlobalStateModel item) => DropdownMenuItem<GlobalStateModel>(
                        value: item,
                        child: Text(
                          item.state!,
                          style: AppTextStyle.bodyNormalRegular,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                if (value != null) {
                  homeController.localCompareFilters.stateId = value.id;
                  Get.find<AppConfigController>()
                      .getPositionsRequest(null, value.id!, null, null, null);
                  homeController.update();
                  Get.find<AppConfigController>().update();
                }
                return null;
              },
            ),
            if (fromBallot == true)
              Column(
                children: [
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonDropdownFormField(
                    dropdownIcon: const SizedBox(),
                    label: AppTexts.position,
                    value: homeController.localCompareFilters.positionId != null
                        ? Get.find<AppConfigController>()
                            .getPositionFromId(homeController.localCompareFilters.positionId!)
                        : null,
                    hintText: Text(
                      AppTexts.egPresident,
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    items: Get.find<AppConfigController>()
                        .positions
                        .map(
                            (GlobalPartyLevelModel item) => DropdownMenuItem<GlobalPartyLevelModel>(
                                  value: item,
                                  child: Text(
                                    item.name!,
                                    style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                                    // overflow: TextOverflow.ellipsis,
                                  ),
                                ))
                        .toList(),
                    onChanged: (dynamic value) {
                      homeController.localCompareFilters.positionId = value?.id;
                      homeController.update();
                      return "";
                    },
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonDropdownFormField(
                    dropdownIcon: const SizedBox(),
                    label: AppTexts.party,
                    value: homeController.localCompareFilters.partyId != null
                        ? Get.find<AppConfigController>()
                            .getAffiliationObjectFromId(homeController.localCompareFilters.partyId!)
                        : null,
                    hintText: Text(
                      AppTexts.egDemocrats,
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    items: Get.find<AppConfigController>()
                        .partyAffiliations
                        .map(
                            (GlobalPartyLevelModel item) => DropdownMenuItem<GlobalPartyLevelModel>(
                                  value: item,
                                  child: Text(
                                    item.name!,
                                    style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ))
                        .toList(),
                    onChanged: (dynamic value) {
                      homeController.localCompareFilters.partyId = value?.id;
                      homeController.update();
                      return;
                    },
                  ),
                  // WidgetSpacer(
                  //   height: 16.h,
                  // ),
                  // CommonDropdownFormField(
                  //   dropdownIcon: const SizedBox(),/// -------> as year filter is not valid not find your ballot and on general compare we are not dealing with year filter
                  //   label: AppTexts.year,
                  //   hintText: Text(
                  //     AppTexts.eg2024,
                  //     style: AppTextStyle.bodyNormalRegular
                  //         .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  //   ),
                  //   items: years
                  //       .map((String item) => DropdownMenuItem<String>(
                  //             value: item,
                  //             child: Text(
                  //               item,
                  //               style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                  //               // overflow: TextOverflow.ellipsis,
                  //             ),
                  //           ))
                  //       .toList(),
                  //   onChanged: (dynamic value) {
                  //     homeController.localCompareFilters. = value?.id;
                  //     homeController.update();
                  //     return null;
                  //   },
                  // ),
                ],
              ),
            // WidgetSpacer(
            //   height: 16.h,
            // ),
            // CommonTextFieldNewWithLabel(
            //   outerLabelText: AppTexts.name,
            //   hintText: "",
            //   onSaved: (value) {},
            //   validator: (value) {
            //     return null;
            //   },
            // ),

            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.apply,
                isActive: homeController.localCompareFilters.stateId != null,
                textColor: homeController.localCompareFilters.stateId != null
                    ? AppColors.white
                    : AppColors.generalOnDisabled,
                onTap: () {
                  if (fromBallot!) {
                    homeController.update();
                    Get.back();
                  } else {
                    homeController.comparePoliticiansListing = null;
                    homeController.update();
                    homeController.getPoliticiansToCompare(homeController.localCompareFilters);
                    Get.back();
                  }
                },
              ),
            ),
          ],
        ),
      );
    });
  }
}
