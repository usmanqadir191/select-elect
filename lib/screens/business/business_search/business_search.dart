import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/business/business_search/business_category.dart';
import 'package:select_elect/screens/business/business_search/business_location.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/job_components/job_filter.dart';
import 'package:select_elect/screens/components/job_components/location_bottomsheet_data.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class BusinessSearch extends StatelessWidget {
  const BusinessSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(
            titleWidget: CommonTextFieldNewWithLabel(
              outerLabelText: "",
              hintText: "Search Business",
              showLabel: false,
              disableBorder: true,
              prefixSvg: AppAssets.search,
              isDense: true,
              prefixHeight: 10,
              autoFocused: false,
              prefixWidth: 10,
              contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
              fillColor: AppColors.generalBG1,
              onSaved: (value) {},
              validator: (value) {
                return null;
              },
            ),
            actions: [
              WidgetSpacer(
                width: 16.w,
              )
            ]),
        body: Column(
          children: [
            WidgetSpacer(
              height: 8.h,
            ),
            SizedBox(
              height: 28.h,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: 16.w, right: 16.w),
                children: [
                  if (vendorController.isUnionShop.isTrue)
                    JobFilterFilled(
                        text: AppTexts.unionShop,
                        isShowIcon: false,
                        onTap: () {
                          vendorController.isUnionShop.value = false;
                          vendorController.update();
                        })
                  else
                    JobFilter(
                        text: AppTexts.unionShop,
                        showIcon: false,
                        onTap: () {
                          vendorController.isUnionShop.value = true;
                          vendorController.update();
                        }),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  // if (jobController.jobSearchModel.value.state != null ||
                  //     jobController.jobSearchModel.value.city != null)
                  //   JobFilterFilled(
                  //       text:
                  //       "${jobController.jobSearchModel.value.state} ${jobController.jobSearchModel.value.state != null && jobController.jobSearchModel.value.state!.isNotEmpty && jobController.jobSearchModel.value.city != null && jobController.jobSearchModel.value.city!.isNotEmpty ? "," : ""} ${jobController.jobSearchModel.value.city}",
                  //       onTap: () {
                  //         jobController.jobSearchModel.value.state = null;
                  //         jobController.jobSearchModel.value.city = null;
                  //         jobController.update();
                  //       })
                  // else
                  JobFilter(
                      text: AppTexts.location,
                      onTap: () {
                        Util.jobLocationFilter(BusinessLocationSearch());
                      }),
                  // WidgetSpacer(
                  //   width: 8.w,
                  // ),
                  // JobFilter(
                  //     text: AppTexts.category,
                  //     onTap: () {
                  //       Util.jobLocationFilter(BusinessCategorySearch());
                  //     }),
                ],
              ),
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    child: CommonDiscoverCard(
                      isPolitician: false,
                      partyName: "",
                      name: "UserName",
                      followers: '3.5k',
                      imageUrl: "",
                      errorImage: splitFullNameToFirstAndLastName("AB Ac" ?? ""),
                      about:
                          "In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate the visual form of a document or a typeface without relying on meaningful content. ",
                      followOnTap: () {
                        ///Follow On Tap
                      },
                      onTap: () {},
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    });
  }
}
