import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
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
    return GetBuilder<JobBoardController>(builder: (jobController) {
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
          // padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              SizedBox(
                  height: 48.h,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.only(left: 16.w, right: 16.w),
                    children: [
                      Row(
                        children: [
                          if (jobController.jobSearchModel.value.state != null ||
                              jobController.jobSearchModel.value.city != null)
                            JobFilterFilled(
                                text:
                                    "${jobController.jobSearchModel.value.state} ${jobController.jobSearchModel.value.state != null && jobController.jobSearchModel.value.state!.isNotEmpty && jobController.jobSearchModel.value.city != null && jobController.jobSearchModel.value.city!.isNotEmpty ? "," : ""} ${jobController.jobSearchModel.value.city}",
                                onTap: () {
                                  jobController.jobSearchModel.value.state = null;
                                  jobController.jobSearchModel.value.city = null;
                                  jobController.update();
                                })
                          else
                            JobFilter(
                                text: AppTexts.location,
                                onTap: () {
                                  Util.jobLocationFilter(LocationBottomSheetData());
                                }),
                          WidgetSpacer(
                            width: 8.w,
                          ),
                          if (jobController.jobSearchModel.value.posterType != null ||
                              jobController.jobSearchModel.value.posterName != null)
                            JobFilterFilled(
                                text:
                                    "${jobController.jobSearchModel.value.posterType ?? ""} ${jobController.jobSearchModel.value.posterType != null && jobController.jobSearchModel.value.posterType!.isNotEmpty && jobController.jobSearchModel.value.posterName != null && jobController.jobSearchModel.value.posterName!.isNotEmpty ? ":" : ""} ${jobController.jobSearchModel.value.posterName ?? ""}",
                                onTap: () {
                                  jobController.jobSearchModel.value.posterType = null;
                                  jobController.jobSearchModel.value.posterName = null;
                                  jobController.update();
                                })
                          else
                            JobFilter(
                                text: AppTexts.poster,
                                onTap: () {
                                  Util.jobLocationFilter(PosterBottomSheetData());
                                }),
                          if (fromPrivate == false)
                            WidgetSpacer(
                              width: 8.w,
                            ),
                          if (fromPrivate == false)
                            if (jobController.jobSearchModel.value.jobType != null)
                              JobFilterFilled(
                                  text: jobController.jobSearchModel.value.jobType ?? "",
                                  onTap: () {
                                    jobController.jobSearchModel.value.jobType = null;
                                    jobController.update();
                                  })
                            else
                              JobFilter(
                                  text: AppTexts.jobType,
                                  onTap: () {
                                    Util().jobTypeFilter();
                                  }),
                          WidgetSpacer(
                            width: 8.w,
                          ),
                          if (jobController.jobSearchModel.value.salaryType != null ||
                              jobController.jobSearchModel.value.minSalary != null ||
                              jobController.jobSearchModel.value.maxSalary != null)
                            JobFilterFilled(
                                text:
                                    "${jobController.jobSearchModel.value.minSalary ?? ""} ${jobController.jobSearchModel.value.minSalary != null && jobController.jobSearchModel.value.minSalary!.isNotEmpty && jobController.jobSearchModel.value.maxSalary != null && jobController.jobSearchModel.value.maxSalary!.isNotEmpty ? "-" : ""} ${jobController.jobSearchModel.value.maxSalary ?? ""}${jobController.jobSearchModel.value.minSalary != null && jobController.jobSearchModel.value.minSalary!.isNotEmpty && jobController.jobSearchModel.value.salaryType != null ? "/" : ""}${jobController.jobSearchModel.value.salaryType ?? ""}",
                                onTap: () {
                                  jobController.jobSearchModel.value.salaryType = null;
                                  jobController.jobSearchModel.value.minSalary = null;
                                  jobController.jobSearchModel.value.maxSalary = null;
                                  jobController.update();
                                })
                          else
                            JobFilter(
                                text: AppTexts.salary,
                                onTap: () {
                                  Util.jobLocationFilter(SalaryBottomSheetData());
                                }),
                        ],
                      ),
                    ],
                  )),
            ],
          ),
        ),
      );
    });
  }
}
