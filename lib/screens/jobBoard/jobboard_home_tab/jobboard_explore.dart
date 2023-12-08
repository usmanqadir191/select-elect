import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/job_components/common_job_card.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class JobBoardExplore extends StatelessWidget {
  const JobBoardExplore({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Column(
        // padding: EdgeInsets.symmetric(horizontal: 16.w),
        // shrinkWrap: true,
        children: [
          WidgetSpacer(height: 16.h),
          if (jobController.globalMyListOfJob == null &&
              jobController.globalMyListOfJob!.isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "No jobs available right now",
                      style: AppTextStyle.headingsH5,
                    ),
                    WidgetSpacer(
                      height: 4.h,
                    ),
                    // Text(
                    //   "Press the plus button on the top to add your own job. Please note that only approved Politicians, Parties and Organizations can post a job",
                    //   style: AppTextStyle.bodySmallRegular
                    //       .copyWith(color: AppColors.generalSecondary),
                    //   textAlign: TextAlign.center,
                    // ),
                  ],
                ),
              ),
            ),
          if (jobController.globalMyListOfJob != null &&
              jobController.globalMyListOfJob!.isNotEmpty)
            Expanded(
              child: RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () async {
                  Future.delayed(const Duration(seconds: 1), () {
                    jobController.getMyJobListing(updatePage: false);
                  });

                  return;
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: ListView.builder(
                      controller: jobController.jobScrollController,
                      itemCount: jobController.globalMyListOfJob?.length ?? 0,
                      shrinkWrap: false,
                      physics: const ScrollPhysics(),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            jobController.getJobDetailRequest(
                                jobController.globalMyListOfJob?[index].id ?? 0);
                            Get.toNamed(routeJobDetail);
                          },
                          child: CommonJobCard(
                              title: jobController.globalMyListOfJob?[index].title ?? "",
                              cityState:
                                  "${jobController.globalMyListOfJob?[index].city?.name ?? ""}, ${jobController.globalMyListOfJob?[index].state?.state ?? ""} · ${postTimeFormat(jobController.globalMyListOfJob?[index].createdAt ?? DateTime.now().toString())} ",
                              field: jobController.globalMyListOfJob?[index].jobCategory
                                      ?.replaceAll("_", " ")
                                      .capitalize ??
                                  "",
                              salary:
                                  "${jobController.globalMyListOfJob?[index].minSalary}-${jobController.globalMyListOfJob?[index].maxSalary}/ ${jobController.globalMyListOfJob?[index].salaryType?.replaceAll("_", " ").capitalize}",
                              jobType: jobController.globalMyListOfJob?[index].jobType
                                      ?.replaceAll("_", " ")
                                      .capitalize ??
                                  "",
                              userName: jobController
                                      .globalMyListOfJob?[index].user?.firstName ??
                                  "",
                              userImage: jobController.globalMyListOfJob?[index].user
                                      ?.page?.profileImage ??
                                  "",
                              applyOnTap: () {
                                Get.toNamed(routeApplyJob);
                              }),
                        );
                      }),
                ),
              ),
            ),
          WidgetSpacer(height: Platform.isIOS ? 32.h : 16.h),
        ],
      );
    });
  }
}
