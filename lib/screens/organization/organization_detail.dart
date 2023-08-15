import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class OrganizationDetailPage extends StatelessWidget {
  final bool? showAppBar;

  const OrganizationDetailPage({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: showAppBar == true
          ? customAppBar(
              showBackButton: true,
            )
          : null,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WidgetSpacer(
              height: 8.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  AppTexts.organizationDetails,
                  style: AppTextStyle.headingsH5,
                ),
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.organizationName,
                isRequired: true,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  ///TODO of politician prefix on saved
                },
                validator: (value) {
                  ///TODO of politician prefix validator
                  return null;
                },
                onChanged: (value) {
                  ///TODO of politician prefix on changed
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              label: AppTexts.geographicLevel,
              isRequired: true,
              items: Get.find<AppConfigController>()
                  .levels
                  .map((GlobalPartyLevelModel item) =>
                      DropdownMenuItem<GlobalPartyLevelModel>(
                        value: item,
                        child: Text(
                          item.name ?? "",
                          style: AppTextStyle.bodyNormalRegular
                              .copyWith(fontSize: 16.sp),
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              value: "National",
              onChanged: (dynamic value) {},
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Text(
              AppTexts.partisanship,
              style: AppTextStyle.bodySmallMedium,
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            ListView.builder(
              itemCount: partisanship.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 8.h),
                      child: CommonRadioTile(
                        isImageRequired: false,
                        selectedValue: "Partisan",
                        radioButtonValue: partisanship[index],
                        onPressed: () {},
                      ),
                    ),
                  ],
                );
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              label: AppTexts.organizationPosition,
              isRequired: true,
              items: organizationPosition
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
              value: "Conservative",
              onChanged: (dynamic value) {},
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              label: AppTexts.typeOfOrganization,
              isRequired: true,
              items: Get.find<AppConfigController>()
                  .organizationTypes
                  .map((GlobalPartyLevelModel item) =>
                      DropdownMenuItem<GlobalPartyLevelModel>(
                        value: item,
                        child: Text(
                          item.name ?? "",
                          style: AppTextStyle.bodyNormalRegular
                              .copyWith(fontSize: 16.sp),
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              value: GlobalPartyLevelModel(name: "PAC"),
              onChanged: (dynamic value) {},
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
              isRequired: true,
              initialText: "Arizona,USA",
              outerLabelText: AppTexts.location,
              onSaved: (value) {},
              validator: (value) {},
              suffixSvg: AppAssets.marker,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.about,
                isRequired: false,
                minLines: 5,
                maxLines: 5,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  ///TODO of politician prefix on saved
                },
                validator: (value) {
                  ///TODO of politician prefix validator
                  return null;
                },
                onChanged: (value) {
                  ///TODO of politician prefix on changed
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.missionStatement,
                isRequired: false,
                minLines: 5,
                maxLines: 5,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  ///TODO of politician prefix on saved
                },
                validator: (value) {
                  ///TODO of politician prefix validator
                  return null;
                },
                onChanged: (value) {
                  ///TODO of politician prefix on changed
                },
                filled: false),
            WidgetSpacer(
              height: Platform.isIOS ? 42 : 16.h,
            ),
          ],
        ),
      ),
    );
  }
}
