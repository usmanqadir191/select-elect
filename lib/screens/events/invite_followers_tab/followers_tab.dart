import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/common_radio_buttonn.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class FollowersListingTab extends StatelessWidget {
  const FollowersListingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (eventController) {
      return Column(
        children: [
          CommonTextFieldNewWithLabel(
            controller: eventController.followersSearchController,
            outerLabelText: "",
            hintText: "Search person to add",
            autoFocused: false,
            showLabel: false,
            disableBorder: true,
            textInputAction: TextInputAction.next,
            prefixSvg: AppAssets.search,
            prefixPadding: EdgeInsets.only(
              left: 6.w,
            ),
            borderRadius: 0.r,
            capitalization: TextCapitalization.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
            onChanged: (value) {
              eventController.update();
            },
            filled: true,
            fillColor: AppColors.generalBG1,
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      eventController.selectAll.toggle();
                      if (eventController.selectAll.isTrue) {
                        eventController.invitedFollowers = [];
                        if (eventController.followersSearchController.text.isEmpty) {
                          eventController.invitedFollowers.addAll(eventController.followers ?? []);
                        } else {
                          eventController.invitedFollowers.addAll(eventController.followers
                                  ?.where((element) => (element.firstName!.toLowerCase().contains(
                                          eventController.followersSearchController.text
                                              .toLowerCase()
                                              .trimRight()) ||
                                      element.firstName!.toLowerCase().contains(eventController
                                          .followersSearchController.text
                                          .toLowerCase()
                                          .trimRight())))
                                  .toList() ??
                              []);
                        }
                      } else {
                        if (eventController.followersSearchController.text.isEmpty) {
                          eventController.invitedFollowers = [];
                        } else {
                          eventController.invitedFollowers.removeWhere((element) => (element
                                  .firstName!
                                  .toLowerCase()
                                  .contains(eventController.followersSearchController.text
                                      .toLowerCase()
                                      .trimRight()) ||
                              element.firstName!.toLowerCase().contains(eventController
                                  .followersSearchController.text
                                  .toLowerCase()
                                  .trimRight())));
                        }
                      }
                      eventController.update();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(top: 8.h, bottom: 4.h),
                      child: Row(
                        children: [
                          CommonRadioButton(selected: eventController.selectAll.value),
                          WidgetSpacer(
                            width: 8.w,
                          ),
                          Text(
                            AppTexts.selectAll,
                            style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.followers,
                    style: AppTextStyle.headingH6,
                  ),
                  if (eventController.followers == null)
                    const ListViewShimmer(
                      totalItems: 4,
                    )
                  else if (eventController.followers?.isEmpty ?? true)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 30.h),
                        child: NoDataFound(
                            title: AppTexts.noFollowerFound,
                            titleSize: 14.sp,
                            subTitle: AppTexts.youDoNotHaveAnyFollower),
                      ),
                    )
                  else
                    Expanded(
                      child: ListView.builder(
                        itemCount: eventController.followers?.length ?? 0,
                        physics: const ScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          if (eventController.followersSearchController.text.isEmpty ||
                              (eventController.followers![index].firstName!.toLowerCase().contains(
                                      eventController.followersSearchController.text
                                          .toLowerCase()
                                          .trimRight()) ||
                                  eventController.followers![index].lastName!
                                      .toLowerCase()
                                      .contains(eventController.followersSearchController.text
                                          .toLowerCase()
                                          .trimRight()))) {
                            return InkWell(
                              onTap: () {
                                if (eventController.invitedFollowers
                                    .where((element) =>
                                        element.id == eventController.followers![index].id)
                                    .toList()
                                    .isNotEmpty) {
                                  eventController.invitedFollowers
                                      .remove(eventController.followers![index]);
                                  eventController.selectAll.value = false;
                                } else {
                                  eventController.invitedFollowers
                                      .add(eventController.followers![index]);
                                  if (eventController.invitedFollowers.length ==
                                      eventController.followers?.length) {
                                    eventController.selectAll.value = true;
                                  }
                                }
                                eventController.update();
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                child: Row(
                                  children: [
                                    CommonRadioButton(
                                        selected: eventController.invitedFollowers
                                                .where((element) =>
                                                    element.id ==
                                                    eventController.followers![index].id)
                                                .toList()
                                                .isNotEmpty
                                            ? true
                                            : false),
                                    WidgetSpacer(
                                      width: 16.w,
                                    ),
                                    ClipOval(
                                      child: CommonCacheNetworkLetter(
                                        imgUrl: addBaseUrlToImagePath(
                                            "${eventController.followers?[index].profileImage}"),
                                        width: 40.h,
                                        height: 40.h,
                                        errorImg: splitFullNameToFirstAndLastName(eventController
                                                    .followers?[index].firstName?.isNotEmpty ??
                                                false
                                            ? "${eventController.followers?[index].firstName} ${eventController.followers?[index].lastName}"
                                            : eventController.followers?[index].email ?? ""),
                                        isPending: false,
                                      ),
                                    ),
                                    WidgetSpacer(
                                      width: 16.w,
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "${eventController.followers?[index].firstName != null && eventController.followers![index].firstName!.isNotEmpty ? ("${eventController.followers![index].firstName} ${eventController.followers![index].lastName}") : eventController.followers?[index].email}",
                                          style: AppTextStyle.bodySmallRegular,
                                        ),
                                        if (eventController.followers?[index].address != null)
                                          Text(
                                            eventController.followers?[index].address ?? "",
                                            style: AppTextStyle.bodySmallRegular
                                                .copyWith(color: AppColors.generalSecondary),
                                          ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            );
                          } else {
                            return const SizedBox();
                          }
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}
