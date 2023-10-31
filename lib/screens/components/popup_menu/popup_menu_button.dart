import 'package:clipboard/clipboard.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_row.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class CommonPopUpMenuButton extends StatelessWidget {
  final List<dynamic>? items;
  final Function(int value)? onSelected;
  final double? width;

  const CommonPopUpMenuButton({super.key, this.items, this.onSelected, this.width});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
        color: AppColors.white,
        padding: EdgeInsets.zero,
        icon: SvgPicture.asset(AppAssets.menu),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadius8)),
        itemBuilder: items != null
            ? (context) => List.generate(
                items!.length,
                (index) => PopupMenuItem<int>(
                    value: index,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: PopUpMenuItemRow(
                      width: width,
                      svg: items![index][1],
                      title: items![index][0],
                    ))).toList()
            : (context) {
                return [
                  PopupMenuItem<int>(
                      value: 0,
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: const PopUpMenuItemRow(
                        svg: AppAssets.shareWhiteSvg,
                        title: "Share",
                      )),
                  PopupMenuItem<int>(
                      value: 1,
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: const PopUpMenuItemRow(
                        svg: AppAssets.copyLinkWhite,
                        title: "Copy Link",
                      )),
                  PopupMenuItem<int>(
                      value: 2,
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: const PopUpMenuItemRow(
                        svg: AppAssets.reportWhiteSvg,
                        title: "Report",
                      )),
                ];
              },
        onSelected: items != null
            ? onSelected
            : (value) async {
                if (value == 0) {
                  await shareIndent("Joseph R.Biden", "text");
                } else if (value == 1) {
                  FlutterClipboard.copy('Joseph R.Biden').then((value) {
                    Util.showToast("Copied");
                  });
                } else if (value == 2) {
                  if (kDebugMode) {
                    print("Logout menu is selected.");
                  }
                }
              });
  }
}

class CommonGrid extends StatelessWidget {
  const CommonGrid({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
        color: AppColors.white,
        padding: EdgeInsets.zero,
        position: PopupMenuPosition.under,
        constraints: BoxConstraints.expand(width: Get.width, height: 220),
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
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppAssets.campaignSvg),
                                Text(
                                  AppTexts.campaign,
                                  style: AppTextStyle.bodySmallRegular,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 30.w,
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Get.back();
                                // Get.find<UserController>()
                                //     .updateIsFromProfileJobBoard(false);
                                Get.toNamed(routeMangeJobBoard);
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(AppAssets.jobBoardSvg),
                                  Text(
                                    AppTexts.jobBoard,
                                    style: AppTextStyle.bodySmallRegular,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 30.w,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppAssets.eventSvg),
                                Text(
                                  AppTexts.event,
                                  style: AppTextStyle.bodySmallRegular,
                                ),
                              ],
                            ),
                          ),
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
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppAssets.adSvg),
                                Text(
                                  AppTexts.ads,
                                  style: AppTextStyle.bodySmallRegular,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 30.w,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppAssets.volunteerSvg),
                                Text(
                                  AppTexts.volunteers,
                                  style: AppTextStyle.bodySmallRegular,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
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
