import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';

import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class TermsConditions extends StatelessWidget {
  const TermsConditions({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppConfigController>(builder: (appConfigController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Html(
                data: appConfigController.termCondition.toString(),
                shrinkWrap: true,
                style: {
                  "b": Style(
                      fontSize: FontSize(16),
                      textAlign: TextAlign.left,
                      color: AppColors.generalPrimary),
                  'p': Style(fontSize: FontSize(16), color: AppColors.generalSecondary),
                  'li': Style(fontSize: FontSize(16), color: AppColors.generalSecondary),
                  'h3': Style(fontSize: FontSize(18), color: AppColors.generalPrimary),

                  ///  '*': Style(margin: Margins.zero),
                },
              ),
              WidgetSpacer(
                height: Platform.isIOS ? 48.h : 24.h,
              )
            ],
          ),
        ),
      );
    });
  }
}
