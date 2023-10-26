import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/screens/components/job_components/common_job_card.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class JobBoardExplore extends StatelessWidget {
  const JobBoardExplore({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      shrinkWrap: true,
      children: [
        WidgetSpacer(height: 16.h),
        ListView.builder(
            itemCount: 8,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Get.toNamed(routeJobDetail);
                },
                child: CommonJobCard(
                    title: "Job Title",
                    cityState: "City,State · 23m ",
                    field: "Marketing",
                    salary: "\$50k-\$70k/year",
                    jobType: "Full Time",
                    applyOnTap: () {
                      Get.toNamed(routeApplyJob);
                    }),
              );
            }),
        WidgetSpacer(height: Platform.isIOS ? 32.h : 16.h),
      ],
    );
  }
}
