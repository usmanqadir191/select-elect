import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/buttons/text_icon_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PostLikeCommentShareWidgets extends StatelessWidget {
  const PostLikeCommentShareWidgets({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ///like widget
        TextIconButton(
          onPressed: () {
            Get.toNamed(routePostInfo);
          },
          iconPath: AssetNames.like,
          label: "1.2m",
        ),
        WidgetSpacer(
          width: 18.w,
        ),

        ///comment widget
        const TextIconButton(
          iconPath: AssetNames.comment,
          label: "503k",
        ),
        WidgetSpacer(
          width: 18.w,
        ),

        ///share  widget
        TextIconButton(
          onPressed: () {
            Get.toNamed(routePostInfo);
          },
          iconPath: AssetNames.share,
          label: "23.4k",
        ),
      ],
    );
  }
}
