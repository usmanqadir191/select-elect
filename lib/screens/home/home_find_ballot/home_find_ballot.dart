import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home/component/home_warning_msg.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class HomeFindBallot extends StatelessWidget {
  const HomeFindBallot({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationController>(builder: (notificationCon) {
      return GetBuilder<HomeController>(builder: (
        homeController,
      ) {
        return Scaffold(
            backgroundColor: AppColors.background,
            appBar: customAppBar(
              showBackButton: false,
              title: AppTexts.findYourBallot,
              titleSpacing: 16.w,
              centerTitle: false,
              // leadingWidget: GestureDetector(
              //   onTap: () {
              //     _key.currentState?.openDrawer();
              //   },
              //   child: Row(
              //     crossAxisAlignment: CrossAxisAlignment.center,
              //     children: [
              //       WidgetSpacer(
              //         width: 3.w,
              //       ),
              //       IconButton(
              //         onPressed: null,
              //         icon: SvgPicture.asset(
              //           AppAssets.menuBurgerSvg,
              //           width: 16.w,
              //           height: 20.w,
              //           fit: BoxFit.contain,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              actions: [
                CommonIconButton(
                  onTap: () {
                    Get.find<DiscoverSearchController>()
                        .animateSearchTabToRelatedTab(PageTypeEnums.Post);
                    Get.find<DiscoverSearchController>().isGeneralSearch.value = true;
                    Get.find<DiscoverSearchController>().searchController.clear();
                    Get.find<DiscoverSearchController>().update();
                    Get.toNamed(routeSearch, arguments: true);
                  },
                  svg: AppAssets.search,
                  showBorder: false,
                ),
                CommonIconButton(
                  onTap: () {
                    Get.find<HomeController>().compareList.clear();
                    if (Get.find<HomeController>().comparePoliticiansListing?.isEmpty ?? true) {
                      Get.find<HomeController>().getPoliticiansToCompare(
                          Get.find<HomeController>().localCompareFilters,
                          updatePage: false);
                    }
                    Get.toNamed(routeProfileCompare);
                  },
                  svg: AppAssets.compare,
                  showBorder: false,
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    CommonIconButton(
                      onTap: () {
                        Get.toNamed(routeNotificationScreen);
                        notificationCon.getNotificationsListingRequest();
                      },
                      svg: AppAssets.bellDarker,
                      showBorder: false,
                    ),
                    if ((notificationCon.notifications
                                ?.where(
                                    (element) => element.status == NotificationStatuses.unread.name)
                                .toList()
                                .length ??
                            0) >
                        0)
                      Positioned(
                        right: 8.w,
                        top: 20.h,
                        child: Container(
                          width: 8.h,
                          height: 8.h,
                          decoration: const BoxDecoration(
                              color: AppColors.statesError500, shape: BoxShape.circle),
                        ),
                      )
                  ],
                ),
                WidgetSpacer(
                  width: 10.w,
                )
              ],
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  if (Get.find<UserController>().checkIfUserDataIsFilled() == true)
                    if (homeController.isClose.value == false)
                      HomeWarningMSG(
                        showSecondaryText: true,
                        closeOnTap: () {
                          homeController.closeHomePopUp(true);
                          homeController.update();
                        },
                      ),
                  WidgetSpacer(
                    height: 24.h,
                  ),
                  Form(
                    key: homeController.formKey,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppTexts.location,
                            style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                          ),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          SizedBox(
                            height: 50.h,
                            child: GooglePlaceAutoCompleteTextField(
                              textEditingController: homeController.addressSearchController,
                              googleAPIKey: "AIzaSyCNbXXyMiOPWI58Rxm6Pj8AxnJ_ytYKToU",
                              textStyle: AppTextStyle.bodyNormalRegular.copyWith(height: 1.6),

                              inputDecoration: InputDecoration(
                                  isDense: true,
                                  focusedBorder: InputBorder.none,
                                  hintStyle: AppTextStyle.bodyNormalRegular.copyWith(
                                      color: AppColors.generalPlaceHolder, fontSize: 14.sp),
                                  hintText: "Kansas, USA",
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                                  enabledBorder: InputBorder.none,
                                  border: InputBorder.none,
                                  errorBorder: InputBorder.none,
                                  suffixIcon: GestureDetector(
                                    onTap: () async {
                                      homeController.findYourBallotAddress.value =
                                          await getCurrentPosition() ?? "";
                                      homeController.addressSearchController.text =
                                          homeController.findYourBallotAddress.value;
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          child: Center(
                                            child: SvgPicture.asset(
                                              AppAssets.marker,
                                              height: 18.w,
                                              width: 18.w,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                              isCrossBtnShown: false,
                              debounceTime: 200,
                              // default 600 ms,
                              countries: const ["US"],
                              isLatLngRequired: true,
                              // if you required coordinates from place detail
                              getPlaceDetailWithLatLng: (Prediction prediction) {
                                // this method will return latlng with place detail

                                homeController.update();
                              },
                              // ack is called when isLatLngRequired is true
                              itemClick: (Prediction prediction) {
                                homeController.addressSearchController.text =
                                    prediction.description!;
                                homeController.addressSearchController.selection =
                                    TextSelection.fromPosition(
                                        TextPosition(offset: prediction.description?.length ?? 0));
                              },
                              // if we want to make custom list item builder
                              itemBuilder: (context, index, Prediction prediction) {
                                return Container(
                                  padding: const EdgeInsets.all(10),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.location_on),
                                      SizedBox(
                                        width: 7.w,
                                      ),
                                      Expanded(child: Text(prediction.description ?? ""))
                                    ],
                                  ),
                                );
                              },
                              // if you want to add separator between list items
                              seperatedBuilder: const Divider(),
                              // want to show close icon
                            ),
                          ),
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          GetBuilder<AppConfigController>(builder: (appConfigController) {
                            return CommonDropdownFormField(
                              label: AppTexts.electionYear,
                              hintText: Text(
                                AppTexts.yearY,
                                style: AppTextStyle.bodyNormalRegular
                                    .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                              ),
                              items: (appConfigController.positionsYears)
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
                              value: homeController.findYourBallotYear ??
                                  ((appConfigController.positionsYears.isNotEmpty)
                                      ? appConfigController.positionsYears.first
                                      : null),
                              onChanged: (dynamic value) {
                                homeController.findYourBallotYear = value;
                                homeController.update();
                                return null;
                              },
                              validator: (value) {
                                return simpleValidator(value, null);
                              },
                              onSearch: (DropdownMenuItem item, text) {
                                return item.value
                                    .toString()
                                    .toLowerCase()
                                    .contains(text.toString().toLowerCase());
                              },
                              onSaved: (dynamic value) {
                                homeController.findYourBallotYear = value;
                                homeController.update();
                                return null;
                              },
                            );
                          }),
                          WidgetSpacer(
                            height: 24.h,
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: MainButton(
                              title: AppTexts.search,
                              isActive: true,
                              titleStyle: AppTextStyle.bodyNormalBold
                                  .copyWith(fontSize: 16.sp, color: AppColors.background),
                              onTap: () {
                                homeController.compareList.clear();
                                closeKeyBoard(context);
                                if (homeController.formKey.currentState!.validate()) {
                                  homeController.formKey.currentState!.save();
                                  homeController.findYourBallotListing = [];
                                  homeController.update();
                                  if (homeController.addressSearchController.text.isNotEmpty &&
                                      (homeController.findYourBallotYear?.isNotEmpty ?? false)) {
                                    homeController.getFindYourBallotRequest(
                                        homeController.addressSearchController.text,
                                        homeController.findYourBallotYear!);
                                  } else {
                                    Util.showErrorSnackBar("Add an address to proceed");
                                  }
                                }
                              },
                            ),
                          ),
                          WidgetSpacer(
                            height: 30.h,
                          ),
                          // const CommonAds(),
                          // WidgetSpacer(
                          //   height: 48.h,
                          // ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ));
      });
    });
  }
}
