import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/member_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/meeting_widget/member_title.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';

class MembersListing extends StatelessWidget {
  const MembersListing({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MemberController>(builder: (memberController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            title: AppTexts.members,
            centerTitle: false,
            actions: [
              CommonIconButton(
                onTap: () {
                  Get.toNamed(routeAddNewMember);
                },
                svg: AppAssets.add,
                showBorder: false,
                iconColor: AppColors.generalPrimary,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
              )
            ]),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              // WidgetSpacer(
              //   height: 8.h,
              // ),
              Expanded(
                child: memberController.globalMemberList == null
                    ? const ListViewShimmer(
                        totalItems: 5,
                      )
                    : memberController.globalMemberList!.isEmpty
                        ? const Align(
                            alignment: Alignment.center,
                            child: NoDataFound(
                              title: AppTexts.youDontHaveAnyMember,
                              subTitle: AppTexts.pressThePlusToAddMember,
                            ))
                        : ListView.builder(
                            itemCount: memberController.globalMemberList?.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Container(
                                padding: EdgeInsets.symmetric(vertical: 8.h),
                                child: CommonMemberTile(
                                  onPressed: () {
                                    memberController.updateMyMember(
                                        memberController.globalMemberList![index]);
                                    Get.toNamed(routeMemberDetail);
                                  },
                                  imagePath:
                                      "${memberController.globalMemberList?[index].profileImage}",
                                  title:
                                      "${memberController.globalMemberList?[index].firstName != null && memberController.globalMemberList![index].firstName!.isNotEmpty ? ("${memberController.globalMemberList![index].firstName}${memberController.globalMemberList![index].lastName}") : memberController.globalMemberList?[index].email}",
                                  subTitle:
                                      memberController.globalMemberList?[index].address,
                                  showArrowForward: true,
                                  isPending: memberController.globalMemberList?[index]
                                              .membersPivot?.status ==
                                          "pending"
                                      ? true
                                      : false,
                                ),
                              );
                            },
                          ),
              )
            ],
          ),
        ),
      );
    });
  }
}
