import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/local_data_Controllers/volunteers_data_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/common_drawer_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PoliticianDrawer extends StatelessWidget {
  const PoliticianDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
        color: AppColors.white,
        padding: EdgeInsets.zero,
        position: PopupMenuPosition.under,
        constraints: BoxConstraints.expand(width: Get.width, height: 250),
        offset: Offset.zero,
        elevation: 10,
        icon: SvgPicture.asset(AppAssets.gridSvg),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadius8)),
        itemBuilder: (context) {
          return [
            PopupMenuItem<int>(
                value: 1,
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CommonDrawerWidget(
                              heading: AppTexts.campaign,
                              iconSvg: AppAssets.campaignSvg,
                              onTap: () {
                                //  Get.toNamed(routeEventScreen);
                              }),
                          WidgetSpacer(
                            width: 30.w,
                          ),
                          CommonDrawerWidget(
                              heading: AppTexts.event,
                              iconSvg: AppAssets.eventSvg,
                              onTap: () {
                                //  Get.toNamed(routeEventScreen);
                              }),
                          WidgetSpacer(
                            width: 30.w,
                          ),
                          CommonDrawerWidget(
                              heading: AppTexts.ads,
                              iconSvg: AppAssets.adSvg,
                              onTap: () {
                                //  Get.toNamed(routeEventScreen);
                              }),
                        ],
                      ),
                    ),
                    WidgetSpacer(
                      height: 32.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CommonDrawerWidget(
                              heading: AppTexts.volunteers,
                              iconSvg: AppAssets.volunteerSvg,
                              onTap: () {
                                Get.back();
                                Get.find<VolunteersDataController>()
                                    .politicianVolunteersCountOnTap(
                                  Get.find<PoliticianController>()
                                      .politicianDetail!
                                      .page!,
                                  isPrivate: true,
                                  isFromDrawer: true,
                                );
                                //  Get.toNamed(routeEventScreen);
                              }),
                          WidgetSpacer(
                            width: 30.w,
                          ),
                          CommonDrawerWidget(
                              heading: AppTexts.editProfile,
                              iconSvg: AppAssets.editProfileSvg,
                              onTap: () {
                                //  Get.toNamed(routeEventScreen);
                              }),
                          WidgetSpacer(
                            width: 30.w,
                          ),
                          const Expanded(child: SizedBox()),
                        ],
                      ),
                    ),
                  ],
                )),
          ];
        },
        onSelected: (value) {});
  }
}
