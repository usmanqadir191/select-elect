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
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class InvitedFollowersTab extends StatelessWidget {
  const InvitedFollowersTab({super.key});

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
              left: 4.w,
            ),
            capitalization: TextCapitalization.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 90.w, vertical: 12.h),
            onSaved: (value) {
              //authenticationController.updateUserLocaleModel(value, UserDataEnums.email);
            },
            validator: (value) {
              return null;
            },
            onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
            onChanged: (value) {
              if (value?.isNotEmpty ?? false) {
                eventController.searchedInvitedFollowers = eventController.invitedFollowers
                    .where((element) => ("${element.firstName!} ${element.lastName!}")
                        .toLowerCase()
                        .contains(value?.toString().trimRight().toLowerCase() ?? ""))
                    .toList();
              } else {
                eventController.searchedInvitedFollowers = eventController.invitedFollowers;
              }
              eventController.update();
            },
            filled: true,
            fillColor: AppColors.generalBG1,
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          if (eventController.searchedInvitedFollowers.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.members,
                    style: AppTextStyle.headingH6,
                  ),
                  ListView.builder(
                    itemCount: eventController.searchedInvitedFollowers.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          eventController.invitedFollowers.removeAt(index);
                          if (eventController.invitedFollowers.isEmpty) {
                            eventController.selectAll.value = false;
                            eventController.searchedInvitedFollowers = [];
                          }
                          eventController.searchedInvitedFollowers = [];
                          eventController.searchedInvitedFollowers
                              .addAll(eventController.invitedFollowers);
                          eventController.update();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: Row(
                            children: [
                              const CommonRadioButton(selected: true),
                              WidgetSpacer(
                                width: 16.w,
                              ),
                              ClipOval(
                                child: CommonCacheNetworkLetter(
                                  imgUrl: addBaseUrlToImagePath(
                                      "${eventController.searchedInvitedFollowers[index].profileImage}"),
                                  width: 40.h,
                                  height: 40.h,
                                  errorImg: splitFullNameToFirstAndLastName(
                                      "${eventController.searchedInvitedFollowers[index].firstName ?? eventController.searchedInvitedFollowers[index].email}"),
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
                                    "${eventController.searchedInvitedFollowers[index].firstName != null && eventController.searchedInvitedFollowers[index].firstName!.isNotEmpty ? ("${eventController.searchedInvitedFollowers[index].firstName} ${eventController.searchedInvitedFollowers[index].lastName}") : eventController.searchedInvitedFollowers[index].email}",
                                    style: AppTextStyle.bodySmallRegular,
                                  ),
                                  if (eventController.searchedInvitedFollowers[index].address !=
                                      null)
                                    Text(
                                      eventController.searchedInvitedFollowers[index].address ?? "",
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
            )
          else
            const Expanded(
                child:
                    Center(child: NoDataFound(title: "Please Select Persons first", subTitle: "")))
        ],
      );
    });
  }
}
