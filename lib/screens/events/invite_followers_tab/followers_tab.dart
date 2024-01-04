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
            capitalization: TextCapitalization.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
            onChanged: (value) {
              if (value?.isNotEmpty ?? false) {
                eventController.searchedFollowers = eventController.followers
                    ?.where((element) => ("${element.firstName!} ${element.lastName!}")
                        .toLowerCase()
                        .contains(value?.toString().trimRight().toLowerCase() ?? ""))
                    .toList();
              } else {
                eventController.searchedFollowers = eventController.followers;
              }
              eventController.update();
            },
            filled: true,
            fillColor: AppColors.generalBG1,
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    eventController.selectAll.toggle();
                    if (eventController.selectAll.isTrue) {
                      eventController.invitedFollowers.addAll(eventController.followers ?? []);
                      eventController.searchedInvitedFollowers = eventController.invitedFollowers;
                    } else {
                      eventController.invitedFollowers = [];
                      eventController.searchedInvitedFollowers = [];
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
                          title: AppTexts.noMemberFoundTitle,
                          titleSize: 14.sp,
                          subTitle: AppTexts.youDontHaveAnyMember),
                    ),
                  )
                else
                  ListView.builder(
                    itemCount: eventController.searchedFollowers?.length ?? 0,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          if (eventController.invitedFollowers
                              .contains(eventController.searchedFollowers![index])) {
                            eventController.invitedFollowers
                                .remove(eventController.searchedFollowers![index]);
                            if (eventController.invitedFollowers.isEmpty) {
                              eventController.selectAll.value = false;
                            }
                          } else {
                            eventController.invitedFollowers
                                .add(eventController.searchedFollowers![index]);
                          }
                          eventController.searchedInvitedFollowers
                              .addAll(eventController.invitedFollowers);
                          eventController.update();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: Row(
                            children: [
                              CommonRadioButton(
                                  selected: eventController.invitedFollowers
                                          .contains(eventController.searchedFollowers![index])
                                      ? true
                                      : false),
                              WidgetSpacer(
                                width: 16.w,
                              ),
                              ClipOval(
                                child: CommonCacheNetworkLetter(
                                  imgUrl: addBaseUrlToImagePath(
                                      "${eventController.searchedFollowers?[index].profileImage}"),
                                  width: 40.h,
                                  height: 40.h,
                                  errorImg: splitFullNameToFirstAndLastName(
                                      "${eventController.searchedFollowers?[index].firstName ?? eventController.searchedFollowers?[index].email}"),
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
                                    "${eventController.searchedFollowers?[index].firstName != null && eventController.searchedFollowers![index].firstName!.isNotEmpty ? ("${eventController.searchedFollowers![index].firstName} ${eventController.searchedFollowers![index].lastName}") : eventController.searchedFollowers?[index].email}",
                                    style: AppTextStyle.bodySmallRegular,
                                  ),
                                  if (eventController.searchedFollowers?[index].address != null)
                                    Text(
                                      eventController.searchedFollowers?[index].address ?? "",
                                      style: AppTextStyle.bodySmallRegular
                                          .copyWith(color: AppColors.generalSecondary),
                                    ),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      );
    });
  }
}
