import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/filter_chip/common_filter_chip.dart';
import 'package:select_elect/screens/components/job_components/common_job_card.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/job_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class ManageJobBoard extends StatelessWidget {
  const ManageJobBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(title: AppTexts.manageJob, centerTitle: false, actions: [
          AppBarActionButton(
              onTap: () {
                ///Todo :- Uncomment search
                ///   Get.toNamed(routeJobSearch, arguments: true);
              },
              svg: AppAssets.search),
          WidgetSpacer(
            width: 16.w,
          ),
          GestureDetector(
            onTap: () {
              Get.toNamed(routeCreateJob);
            },
            child: SvgPicture.asset(
              AppAssets.add,
              width: 16.w,
              height: 16.w,
              color: AppColors.generalPrimary,
            ),
          ),
          WidgetSpacer(
            width: 16.w,
          )
        ]),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            jobController.globalMyListOfJob == null
                ? const Expanded(
                    child: JobListViewShimmer(
                      totalItems: 5,
                    ),
                  )
                : jobController.globalMyListOfJob!.isEmpty
                    ? Expanded(
                        child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: const NoDataFound(
                            title: "You didn't post any jobs",
                            subTitle:
                                "Press the plus button on the top to add your own job. Please note that only approved Parties and Organizations can post a job"),
                      ))
                    : Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (jobController.globalMyListOfJob != null &&
                                  jobController.globalMyListOfJob!.isNotEmpty)
                                SizedBox(
                                  height: 25.h,
                                  child: ListView.builder(
                                    itemCount: jobFilter.length,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) {
                                      return Builder(builder: (context) {
                                        return Container(
                                          margin: EdgeInsets.only(right: 4.w),
                                          child: CommonFilterChip(
                                            text: jobFilter[index],
                                            bgColor:
                                                // notificationCon.selectedNotificationFilter.value.isEmpty
                                                //     ?
                                                AppColors.white,
                                            // : AppColors.primary,
                                            textColor: AppColors.generalPrimary,
                                            // textColor: notificationCon.selectedNotificationFilter.value.isEmpty
                                            //     ? AppColors.generalPrimary
                                            //     : AppColors.white,
                                          ),
                                        );
                                      });
                                    },
                                  ),
                                ),
                              if (jobController.globalMyListOfJob != null &&
                                  jobController.globalMyListOfJob!.isNotEmpty)
                                WidgetSpacer(
                                  height: 16.h,
                                ),
                              // if (jobController.globalMyListOfJob != null &&
                              //     jobController.globalMyListOfJob!.isNotEmpty)
                              Expanded(
                                child: ListView.builder(
                                    itemCount: jobController.globalMyListOfJob?.length,
                                    shrinkWrap: true,
                                    controller: jobController.jobScrollController,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                        onTap: () {
                                          jobController.getJobDetailRequest(jobController
                                                  .globalMyListOfJob?[index].id ??
                                              0);
                                          Get.toNamed(routeManageJobDetails);
                                        },
                                        child: CommonJobCard(
                                            title: jobController
                                                    .globalMyListOfJob?[index].title ??
                                                "",
                                            cityState:
                                                "${jobController.globalMyListOfJob?[index].city?.name ?? ""}, ${jobController.globalMyListOfJob?[index].state?.state ?? ""} · ${postTimeFormat(jobController.globalMyListOfJob?[index].createdAt ?? DateTime.now().toString())} ",
                                            field: jobController.globalMyListOfJob?[index]
                                                    .jobCategory ??
                                                "",
                                            salary:
                                                "${jobController.globalMyListOfJob?[index].minSalary}-${jobController.globalMyListOfJob?[index].maxSalary}/ ${jobController.globalMyListOfJob?[index].salaryType?.replaceAll("_", " ").capitalize}",
                                            jobType: jobController
                                                    .globalMyListOfJob?[index].jobType
                                                    ?.replaceAll("_", " ")
                                                    .capitalize ??
                                                "",
                                            isPrivate: true,
                                            userName: jobController
                                                    .globalMyListOfJob?[index]
                                                    .user
                                                    ?.firstName ??
                                                "",
                                            userImage: jobController
                                                    .globalMyListOfJob?[index]
                                                    .user
                                                    ?.page
                                                    ?.profileImage ??
                                                "",
                                            applyOnTap: () {}),
                                      );
                                    }),
                              ),
                            ],
                          ),
                        ),
                      ),
          ],
        ),
      );
    });
  }
}
