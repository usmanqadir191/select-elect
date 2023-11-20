import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/shimmer/job_detail_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class JobDetailTab extends StatelessWidget {
  const JobDetailTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return ListView(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
                      padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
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
                      padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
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
                      padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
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

                // Row(
                //   children: [
                //     ClipOval(
                //       child: CommonCacheNetworkLetter(
                //         imgUrl: jobController.myJobDetail?.user?.profileImage ?? "",
                //         width: 24.h,
                //         height: 24.h,
                //         errorImg: splitFullNameToFirstAndLastName(
                //             jobController.myJobDetail?.title ?? ""),
                //         isPending: false,
                //         errorImageSize: 12.sp,
                //       ),
                //     ),
                //     WidgetSpacer(
                //       width: 16.w,
                //     ),
                //     Expanded(
                //       child: Text(
                //         jobController.myJobDetail?.user?.firstName ?? "",
                //         style: AppTextStyle.bodyNormalMedium,
                //       ),
                //     ),
                //   ],
                // ),

                WidgetSpacer(
                  height: 24.h,
                ),
                Text(
                  "Expires at ${DateFormat('dd MMM, y').format(DateTime.parse(jobController.myJobDetail?.expirationDate ?? DateTime.now().toString()))}",
                  style: AppTextStyle.bodySmallRegular.copyWith(
                    color: AppColors.generalSecondary,
                  ),
                ),
                WidgetSpacer(
                  height: 10.h,
                ),
                MainButtonWithIcon(
                  onTap: () {},
                  title: AppTexts.editJob,
                  iconPath: AppAssets.editSvg,
                  isOutlined: true,
                  isActive: true,
                  isBefore: true,
                  iconHeight: 15.94.h,
                  iconWidth: 15.94.w,
                  mainAxisAlignment: MainAxisAlignment.center,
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
              ],
            ),
          ),
        ],
      );
    });
  }
}
