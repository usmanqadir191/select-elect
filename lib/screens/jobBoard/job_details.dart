import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/shimmer/job_detail_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class JobDetails extends StatelessWidget {
  const JobDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(showBackButton: true, actions: [
          CommonPopUpMenuButton(
            items: const [
              [AppTexts.share, AppAssets.share1],
              [AppTexts.copyLink, AppAssets.copyLinkWhite],
              [AppTexts.report, AppAssets.reportWhiteSvg],
            ],
            onSelected: (value) async {
              if (value == 0) {
                await shareIndent("Joseph R.Biden", "text");
              } else if (value == 1) {
                FlutterClipboard.copy('Joseph R.Biden').then((value) {
                  Util.showToast("Copied");
                });
              }
            },
          ),
        ]),
        body: jobController.myJobDetail == null
            ? const JobDetailShimmer()
            : SingleChildScrollView(
                // padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            jobController.myJobDetail?.title ?? "",
                            style: AppTextStyle.headingsH5,
                          ),
                          Text(
                            "${jobController.myJobDetail?.city?.name ?? ""} , ${jobController.myJobDetail?.state?.state ?? ""} · ${postTimeFormat(jobController.myJobDetail?.createdAt ?? DateTime.now().toString())}",
                            style: AppTextStyle.bodySmallRegular.copyWith(
                              color: AppColors.generalSecondary,
                            ),
                          ),
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          Row(
                            children: [
                              Container(
                                padding:
                                    EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
                                decoration: BoxDecoration(
                                    color: AppColors.primary100,
                                    borderRadius: BorderRadius.circular(400.r)),
                                child: Text(
                                  jobController.myJobDetail?.jobCategory
                                          ?.replaceAll("_", " ")
                                          .capitalize ??
                                      "",
                                  style: AppTextStyle.captionMedium.copyWith(
                                    color: AppColors.primary700,
                                  ),
                                ),
                              ),
                              WidgetSpacer(
                                width: 4.w,
                              ),
                              Container(
                                padding:
                                    EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
                                decoration: BoxDecoration(
                                    color: AppColors.secondary100,
                                    borderRadius: BorderRadius.circular(400.r)),
                                child: Text(
                                  jobController.myJobDetail?.jobType
                                          ?.replaceAll("_", " ")
                                          .capitalize ??
                                      "",
                                  style: AppTextStyle.captionMedium.copyWith(
                                    color: AppColors.secondary,
                                  ),
                                ),
                              ),
                              WidgetSpacer(
                                width: 4.w,
                              ),
                              Container(
                                padding:
                                    EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
                                decoration: BoxDecoration(
                                    color: AppColors.statesSuccess100,
                                    borderRadius: BorderRadius.circular(400.r)),
                                child: Text(
                                  "${jobController.myJobDetail?.minSalary ?? ""}-${jobController.myJobDetail?.maxSalary ?? ""}/${jobController.myJobDetail?.salaryType?.replaceAll("_", " ").capitalize ?? ""}",
                                  style: AppTextStyle.captionMedium.copyWith(
                                    color: AppColors.statesSuccess500,
                                  ),
                                ),
                              )
                            ],
                          ),
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          Row(
                            children: [
                              ClipOval(
                                child: CommonCacheNetworkLetter(
                                  imgUrl: jobController
                                          .myJobDetail?.user?.page?.profileImage ??
                                      "",
                                  width: 24.h,
                                  height: 24.h,
                                  errorImg: splitFullNameToFirstAndLastName(
                                      jobController.myJobDetail?.title ?? ""),
                                  isPending: false,
                                  errorImageSize: 9.sp,
                                ),
                              ),
                              WidgetSpacer(
                                width: 16.w,
                              ),
                              Expanded(
                                child: Text(
                                  jobController.myJobDetail?.user?.firstName ?? "",
                                  style: AppTextStyle.bodyNormalMedium,
                                ),
                              ),
                            ],
                          ),
                          WidgetSpacer(
                            height: 20.h,
                          ),
                          Text(
                            "Expires at ${DateFormat('dd MMM, y').format(DateTime.parse(jobController.myJobDetail?.expirationDate ?? DateTime.now().toString()))}",
                            style: AppTextStyle.bodySmallRegular.copyWith(
                              color: AppColors.generalSecondary,
                            ),
                          ),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: MainButton(
                              title: AppTexts.apply,
                              isActive: true,
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              titleStyle: AppTextStyle.bodyNormalBold
                                  .copyWith(fontSize: 16.sp, color: AppColors.background),
                              onTap: () {
                                Get.toNamed(routeApplyJob);
                              },
                            ),
                          ),
                          WidgetSpacer(
                            height: 24.h,
                          ),
                          Text(
                            AppTexts.aboutJob,
                            style: AppTextStyle.headingH6,
                          ),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          Text(
                            jobController.myJobDetail?.description ?? "",
                            style: AppTextStyle.bodyNormalRegular
                                .copyWith(color: AppColors.generalPrimary),
                          ),
                          WidgetSpacer(
                            height: 24.h,
                          ),
                          // Text(
                          //   AppTexts.exploreMoreJobs,
                          //   style: AppTextStyle.headingH6,
                          // ),
                          // WidgetSpacer(
                          //   height: 8.h,
                          // ),
                        ],
                      ),
                    ),
                    // SizedBox(
                    //   height: 178.h,
                    //   child: ListView.builder(
                    //       itemCount: 8,
                    //       shrinkWrap: true,
                    //       scrollDirection: Axis.horizontal,
                    //       physics: const BouncingScrollPhysics(),
                    //       padding: EdgeInsets.only(left: 16.w),
                    //       itemBuilder: (context, index) {
                    //         return GestureDetector(
                    //           onTap: () {
                    //             //Get.toNamed(routeJobDetail);
                    //           },
                    //           child: Container(
                    //             margin: EdgeInsets.only(right: 10.w),
                    //             child: CommonJobCard(
                    //                 width: 300.w,
                    //                 title: "Job Title",
                    //                 cityState: "City,State · 23m ",
                    //                 field: "Marketing",
                    //                 salary: "\$50k-\$70k/year",
                    //                 jobType: "Full Time",
                    //                 userImage: "",
                    //                 userName: "",
                    //                 applyOnTap: () {
                    //                   Get.toNamed(routeApplyJob);
                    //                 }),
                    //           ),
                    //         );
                    //       }),
                    // ),
                    // WidgetSpacer(
                    //   height: 32.h,
                    // )
                  ],
                ),
              ),
      );
    });
  }
}
