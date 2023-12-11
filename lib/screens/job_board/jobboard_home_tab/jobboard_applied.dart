import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/screens/components/job_components/common_job_applied_card.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class JobBoardApplied extends StatelessWidget {
  const JobBoardApplied({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        WidgetSpacer(height: 16.h),
        ListView.builder(
            itemCount: 8,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return CommonJobAppliedCard(
                title: "Job Title",
                cityState: "City,State · Applied 23m ago ",
                applyOnTap: () {},
                status: "Pending",
              );
            }),
        WidgetSpacer(height: Platform.isIOS ? 32.h : 16.h),
      ],
    );
  }
}
