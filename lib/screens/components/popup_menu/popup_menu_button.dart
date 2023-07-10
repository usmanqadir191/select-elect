import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_row.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class CommonPopUpMenuButton extends StatelessWidget {
  const CommonPopUpMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
        color: Colors.black,
        padding: EdgeInsets.zero,
        icon: SvgPicture.asset(AppAssets.menu),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadius8)),
        itemBuilder: (context) {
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
        onSelected: (value) async {
          if (value == 0) {
            await shareIndent("Joseph R.Biden", "text");
          } else if (value == 1) {
            FlutterClipboard.copy('Joseph R.Biden').then((value) {
              Util.showToast("Copied");
            });
          } else if (value == 2) {
            print("Logout menu is selected.");
          }
        });
  }
}
