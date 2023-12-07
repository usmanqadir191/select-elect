import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/member_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_with_pending.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class MemberDetail extends StatelessWidget {
  const MemberDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MemberController>(builder: (memberController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                decoration: BoxDecoration(
                    color: AppColors.primary100,
                    borderRadius: BorderRadius.circular(8.r)),
                child: Column(
                  children: [
                    ClipOval(
                      child: CustomCachedWithPendingAndErrorImg(
                        imgUrl: addBaseUrlToImagePath(
                            "${memberController.myMember?.profileImage}"),
                        width: 100.h,
                        height: 100.h,
                        errorImage: SvgPicture.asset(AppAssets.dummyUser),
                        right: 12.w,
                        bottom: 15.h,
                        showPadding:
                            memberController.myMember?.membersPivot?.status == "pending"
                                ? true
                                : false,
                      ),
                    ),
                    if (memberController.myMember?.firstName != null)
                      WidgetSpacer(
                        height: 16.h,
                      ),
                    if (memberController.myMember?.firstName != null)
                      Text(
                        "${memberController.myMember?.firstName}${memberController.myMember?.lastName}",
                        style: AppTextStyle.headingsH5,
                      ),
                    Text(
                      "${memberController.myMember?.email}",
                      style: AppTextStyle.bodyNormalMedium,
                    ),
                    if (memberController.myMember?.address != null)
                      Text(
                        "${memberController.myMember?.address}",
                        style: AppTextStyle.captionRegular.copyWith(
                          color: AppColors.generalSecondary,
                        ),
                      ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    MainButton(
                      title: AppTexts.removeMember,
                      isActive: true,
                      isOutlined: true,
                      textColor: AppColors.generalPrimary,
                      onTap: () async {
                        await memberController.deleteMemberRequest(
                            Get.find<PartyController>()
                                    .myPartyDetails
                                    ?.page
                                    ?.id
                                    ?.toString() ??
                                "",
                            "${memberController.myMember?.id}");
                      },
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      );
    });
  }
}
