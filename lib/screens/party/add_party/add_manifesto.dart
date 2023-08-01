import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddPartyManifesto extends StatelessWidget {
  final bool? showAppBar;
  const AddPartyManifesto({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: showAppBar == true
          ? customAppBar(
              showBackButton: true,
            )
          : null,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          children: [
            WidgetSpacer(
              height: 8.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  AppTexts.manifesto,
                  style: AppTextStyle.headingsH5,
                ),
                Text(
                  "*",
                  style: AppTextStyle.headingsH5.copyWith(color: AppColors.secondary500),
                ),
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            AddMediaPlaceholder(
              onPressed: () async {
                pickFile();
              },
              height: 160.h,
              width: 358.w,
              isAddMore: false,
              iconPath: AppAssets.add,
              textStyle: AppTextStyle.bodySmallRegular
                  .copyWith(color: AppColors.generalSecondary),
              iconColor: AppColors.primary700,
              title: AppTexts.manifestoTitle,
            )
          ],
        ),
      ),
    );
  }
}
