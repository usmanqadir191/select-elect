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
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              WidgetSpacer(
                height: 8.h,
              ),
              ListView.builder(
                itemCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: const UsersListItemWidget(
                      title: "Cory Skinner",
                      subTitle: "Designation",
                      showArrowForward: true,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      );
    });
  }
}
