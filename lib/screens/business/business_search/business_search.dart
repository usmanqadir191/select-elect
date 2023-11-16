import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/business/business_search/business_location.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/job_components/job_filter.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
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
                  if (vendorController.businessSearchModel.value.isUnionShop == 1)
                    JobFilterFilled(
                        text: AppTexts.unionShop,
                        isShowIcon: false,
                        onTap: () {
                          vendorController.businessSearchModel.value.isUnionShop = 0;
                          vendorController.update();
                        })
                  else
                    JobFilter(
                        text: AppTexts.unionShop,
                        showIcon: false,
                        onTap: () {
                          vendorController.businessSearchModel.value.isUnionShop = 1;
                          vendorController.update();
                        }),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  if (vendorController.businessSearchModel.value.stateId != null ||
                      vendorController.businessSearchModel.value.cityId != null)
                    JobFilterFilled(
                        text:
                            "${vendorController.businessSearchModel.value.stateName ?? ""} ${vendorController.businessSearchModel.value.stateName != null && vendorController.businessSearchModel.value.stateName!.isNotEmpty && vendorController.businessSearchModel.value.cityName != null && vendorController.businessSearchModel.value.cityName!.isNotEmpty ? "," : ""} ${vendorController.businessSearchModel.value.cityName ?? ""}",
                        onTap: () {
                          vendorController.businessSearchModel.value.stateId = null;
                          vendorController.businessSearchModel.value.cityId = null;
                          vendorController.businessSearchModel.value.cityName = null;
                          vendorController.businessSearchModel.value.stateName = null;
                          vendorController.cityList.clear();
                          vendorController.update();
                        })
                  else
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
            if (vendorController.searchBusinessModelValidation() == true)
              vendorController.myBusinessSearch == null
                  ? const CircularProgressIndicator.adaptive()
                  : vendorController.myBusinessSearch!.isEmpty
                      ? const NoDataFound(
                          title: "No Data Found ",
                          subTitle: "We cannot find any matches for you search term")
                      : Expanded(
                          child: ListView.builder(
                            itemCount: vendorController.myBusinessSearch?.length,
                            shrinkWrap: true,
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            physics: const BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(bottom: 12.h),
                                child: CommonDiscoverCard(
                                  isPolitician: false,
                                  partyName: "",
                                  name: vendorController.myBusinessSearch?[index].name ??
                                      "",
                                  followers: '3.5k',
                                  imageUrl: "",
                                  errorImage: splitFullNameToFirstAndLastName("AB Ac"),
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
