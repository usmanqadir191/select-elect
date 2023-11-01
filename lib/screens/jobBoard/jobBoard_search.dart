import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/job_components/job_filter.dart';
import 'package:select_elect/screens/components/job_components/location_bottomsheet_data.dart';
import 'package:select_elect/screens/components/job_components/poster_bottomsheet_data.dart';
import 'package:select_elect/screens/components/job_components/salary_bottomsheet_data.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/util.dart';

import '../components/text_field/common_textfield_with_label.dart';

class JobBoardSearch extends StatelessWidget {
  final bool fromPrivate;
  const JobBoardSearch({super.key, required this.fromPrivate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: customAppBar(
          titleWidget: CommonTextFieldNewWithLabel(
            outerLabelText: "",
            hintText: "Search job",
            showLabel: false,
            disableBorder: true,
            prefixSvg: AppAssets.search,
            isDense: true,
            prefixHeight: 10,
            autoFocused: false,
            prefixWidth: 10,
            contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
            fillColor: AppColors.generalBG1,
            onSaved: (value) {},
            validator: (value) {
              return null;
            },
          ),
          actions: [
            WidgetSpacer(
              width: 16.w,
            )
          ]),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 12.h),
              child: Row(
                children: [
                  JobFilter(
                      text: AppTexts.location,
                      onTap: () {
                        Util.jobLocationFilter(const LocationBottomSheetData());
                      }),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  JobFilter(
                      text: AppTexts.poster,
                      onTap: () {
                        Util.jobLocationFilter(const PosterBottomSheetData());
                      }),
                  if (fromPrivate == false)
                    WidgetSpacer(
                      width: 8.w,
                    ),
                  if (fromPrivate == false)
                    JobFilter(
                        text: AppTexts.jobType,
                        onTap: () {
                          Util().jobTypeFilter();
                        }),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  JobFilter(
                      text: AppTexts.salary,
                      onTap: () {
                        Util.jobLocationFilter(const SalaryBottomSheetData());
                      }),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
