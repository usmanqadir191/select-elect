import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/local/add_vendor/business_search_model.dart';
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
            onLeadingTap: () {
              Get.back();
              vendorController.businessSearchModel.value = BusinessSearchModel();
              vendorController.myBusinessSearch = null;
              vendorController.update();
            },
            titleWidget: CommonTextFieldNewWithLabel(
              outerLabelText: "",
              hintText: "Search Business",
              showLabel: false,
              disableBorder: true,
              controller: vendorController.businessSearchText,
              prefixSvg: AppAssets.search,
              isDense: true,
              prefixHeight: 10,
              onFieldSubmit: (value) async {
                await vendorController.getBusinessSearchListingRequest();
              },
              suffixSvg:
                  vendorController.businessSearchText.text.isNotEmpty ? AppAssets.cross : null,
              suffixOnTap: () {
                vendorController.businessSearchText.clear();
                vendorController.businessSearchModel.value.searchKeyWord = null;
                vendorController.update();
              },
              autoFocused: false,
              prefixWidth: 10,
              contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
              fillColor: AppColors.generalBG1,
              onSaved: (value) {},
              validator: (value) {
                return null;
              },
              onChanged: (values) {
                vendorController.businessSearchText.text = values ?? "";

                vendorController.businessSearchModel.value.searchKeyWord = values ?? "";
                vendorController.update();
                if (vendorController.businessSearchText.text.length > 1) {
                  vendorController.getBusinessSearchListingRequest();
                }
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
                          vendorController.businessSearchModel.value.isUnionShop = null;
                          vendorController.myBusinessSearch = null;
                          vendorController.update();
                          vendorController.getBusinessSearchListingRequest();
                        })
                  else
                    JobFilter(
                        text: AppTexts.unionShop,
                        showIcon: false,
                        onTap: () {
                          vendorController.businessSearchModel.value.isUnionShop = 1;
                          vendorController.update();
                          vendorController.getBusinessSearchListingRequest();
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

                          vendorController.cityList = [];
                          vendorController.getBusinessSearchListingRequest();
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
                      ? const Expanded(
                          child: NoDataFound(
                              title: AppTexts.noDataFound,
                              subTitle: AppTexts.weCannotFindForYouSearchTerm),
                        )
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
                                  name: vendorController.myBusinessSearch?[index].name ?? "",
                                  followers:
                                      '${vendorController.myBusinessSearch?[index].page?.user?.followersCount ?? 0}',
                                  imageUrl:
                                      "${vendorController.myBusinessSearch?[index].page?.profileImage}",
                                  errorImage: splitFullNameToFirstAndLastName(
                                      "${vendorController.myBusinessSearch?[index].name}"),
                                  about: vendorController.myBusinessSearch?[index].page?.about,
                                  followOnTap: () {
                                    ///TODO -Follow On Tap
                                  },
                                  showFollowButton:
                                      vendorController.myBusinessSearch?[index].page!.createdBy ==
                                              Get.find<UserController>().userModel.value.id
                                          ? false
                                          : true,
                                  onTap: () {
                                    ///TODO -On Tap- open Detail
                                    vendorController.vendorOrBusinessDetail = null;
                                    vendorController.currentVendorId?.value =
                                        vendorController.myBusinessSearch![index].id!;
                                    vendorController.update();
                                    vendorController.getVendorOrBusinessDetailRequest(
                                        vendorController.myBusinessSearch![index].id!);
                                    Get.toNamed(routeViewVendor, arguments: true);
                                  },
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
