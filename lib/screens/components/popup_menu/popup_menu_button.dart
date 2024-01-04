import 'package:clipboard/clipboard.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_row.dart';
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
        padding: const EdgeInsets.symmetric(horizontal: 0),
        splashRadius: 1,
        icon: SvgPicture.asset(
          AppAssets.menu,
          height: 20.h,
          width: 16.w,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadius8)),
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
