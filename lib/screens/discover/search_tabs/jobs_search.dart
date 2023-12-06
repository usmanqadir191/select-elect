import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/screens/components/job_components/common_job_card.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class JobSearch extends StatelessWidget {
  const JobSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(builder: (discoverController) {
      return Column(
        children: [
          WidgetSpacer(height: 5.h),
          if (discoverController.discoverSearchModel?.jobsSearch == null)
            const Expanded(
              child: ListViewShimmer(
                totalItems: 6,
              ),
            )
          else if (discoverController
                  .discoverSearchModel?.jobsSearch?.isEmpty ??
              true)
            const Expanded(
              child: Align(
                  alignment: Alignment.center,
                  child: NoDataFound(
                    title: "No Jobs Found",
                    subTitle: "No jobs found against your search",
                  )),
            )
          else
            Expanded(
              child: ListView.builder(
                  itemCount: discoverController
                      .discoverSearchModel!.jobsSearch!.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(horizontal: 16.h),
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Get.put(JobBoardController(isPrivate: false.obs));
                        Get.find<JobBoardController>().getJobDetailRequest(
                            discoverController.discoverSearchModel!
                                    .jobsSearch![index].id ??
                                0);
                        Get.toNamed(routeJobDetail)
                            ?.then((value) => Get.delete<JobBoardController>());
                      },
                      child: CommonJobCard(
                          title: discoverController.discoverSearchModel!
                                  .jobsSearch![index].title ??
                              "",
                          cityState:
                              "${discoverController.discoverSearchModel!.jobsSearch![index].city?.name ?? ""}, ${discoverController.discoverSearchModel!.jobsSearch![index].state?.state ?? ""} · ${postTimeFormat(discoverController.discoverSearchModel!.jobsSearch![index].createdAt ?? DateTime.now().toString())} ",
                          field: discoverController.discoverSearchModel!
                                  .jobsSearch![index].jobCategory ??
                              "",
                          salary:
                              "${discoverController.discoverSearchModel!.jobsSearch![index].minSalary}-${discoverController.discoverSearchModel!.jobsSearch![index].maxSalary}/ ${discoverController.discoverSearchModel!.jobsSearch![index].salaryType}",
                          jobType: discoverController.discoverSearchModel!
                                  .jobsSearch![index].jobType ??
                              "",
                          userName: discoverController.discoverSearchModel!
                                  .jobsSearch![index].user?.firstName ??
                              "",
                          userImage: discoverController.discoverSearchModel!
                                  .jobsSearch![index].user?.profileImage ??
                              "",
                          applyOnTap: () {
                            // Get.toNamed(routeApplyJob);
                          }),
                    );
                  }),
            ),
          WidgetSpacer(height: Platform.isIOS ? 32.h : 16.h),
        ],
      );
    });
  }
}
