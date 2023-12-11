import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/job_components/common_job_card.dart';
import 'package:select_elect/screens/components/job_components/job_filter.dart';
import 'package:select_elect/screens/components/job_components/location_bottomsheet_data.dart';
import 'package:select_elect/screens/components/job_components/poster_bottomsheet_data.dart';
import 'package:select_elect/screens/components/job_components/salary_bottomsheet_data.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/job_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

import '../components/text_field/common_textfield_with_label.dart';

class JobBoardSearch extends StatelessWidget {
  final bool fromPrivate;

  JobBoardSearch({super.key, required this.fromPrivate});

  TextEditingController searchText = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(
            onLeadingTap: () {
              jobController.clearJobSearch();
              Get.back();
            },
            titleWidget: CommonTextFieldNewWithLabel(
              outerLabelText: "",
              controller: searchText,
              hintText: "Search job",
              showLabel: false,
              disableBorder: true,
              prefixSvg: AppAssets.search,
              isDense: true,
              prefixHeight: 10,
              autoFocused: false,
              onFieldSubmit: (value) async {
                await jobController.searchFromJobs();
              },
              suffixSvg: searchText.text.isNotEmpty ? AppAssets.cross : null,
              suffixOnTap: () {
                searchText.clear();
                jobController.jobSearchModel.value.jobTitle = null;
                jobController.update();
              },
              prefixWidth: 10,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
              fillColor: AppColors.generalBG1,
              onSaved: (value) {},
              validator: (value) {
                return null;
              },
              onChanged: (values) {
                searchText.text = values ?? "";
                jobController.jobSearchModel.value.jobTitle = values ?? "";
                jobController.update();
                if (searchText.text.length > 2) {
                  jobController.searchFromJobs();
                }
              },
            ),
            actions: [
              WidgetSpacer(
                width: 16.w,
              )
            ]),
        body: Column(
          children: [
            SizedBox(
                height: 48.h,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(left: 16.w, right: 16.w),
                  children: [
                    Row(
                      children: [
                        if (jobController.jobSearchModel.value.stateName !=
                                null ||
                            jobController.jobSearchModel.value.cityName != null)
                          JobFilterFilled(
                              text:
                                  "${jobController.jobSearchModel.value.stateName ?? ""} ${jobController.jobSearchModel.value.stateName != null && jobController.jobSearchModel.value.stateName!.isNotEmpty && jobController.jobSearchModel.value.cityName != null && jobController.jobSearchModel.value.cityName!.isNotEmpty ? "," : ""} ${jobController.jobSearchModel.value.cityName ?? ""}",
                              onTap: () {
                                jobController.jobSearchModel.value.state = null;
                                jobController.jobSearchModel.value.city = null;
                                jobController.jobSearchModel.value.cityName =
                                    null;
                                jobController.jobSearchModel.value.stateName =
                                    null;
                                jobController.update();
                                jobController.searchFromJobs();
                              })
                        else
                          JobFilter(
                              text: AppTexts.location,
                              onTap: () {
                                Util.jobLocationFilter(
                                    LocationBottomSheetData());
                              }),
                        if (fromPrivate == false)
                          WidgetSpacer(
                            width: 8.w,
                          ),
                        if (fromPrivate == false)
                          if (jobController.jobSearchModel.value.posterType !=
                                  null ||
                              jobController.jobSearchModel.value.posterName !=
                                  null)
                            JobFilterFilled(
                                text:
                                    "${jobController.jobSearchModel.value.posterType ?? ""} ${jobController.jobSearchModel.value.posterType != null && jobController.jobSearchModel.value.posterType!.isNotEmpty && jobController.jobSearchModel.value.posterName != null && jobController.jobSearchModel.value.posterName!.isNotEmpty ? ":" : ""} ${jobController.jobSearchModel.value.posterName ?? ""}",
                                onTap: () {
                                  jobController
                                      .jobSearchModel.value.posterType = null;
                                  jobController
                                      .jobSearchModel.value.posterName = null;
                                  jobController.update();
                                  jobController.searchFromJobs();
                                })
                          else
                            JobFilter(
                                text: AppTexts.poster,
                                onTap: () {
                                  Util.jobLocationFilter(
                                      PosterBottomSheetData());
                                }),
                        WidgetSpacer(
                          width: 8.w,
                        ),
                        if (jobController.jobSearchModel.value.jobType != null)
                          JobFilterFilled(
                              text: jobController.jobSearchModel.value.jobType!
                                      .replaceAll("_", " ")
                                      .capitalize ??
                                  "",
                              onTap: () {
                                jobController.jobSearchModel.value.jobType =
                                    null;
                                jobController.update();
                                jobController.searchFromJobs();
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
                        if (jobController.jobSearchModel.value.salaryType !=
                                null ||
                            jobController.jobSearchModel.value.minSalary !=
                                null ||
                            jobController.jobSearchModel.value.maxSalary !=
                                null)
                          JobFilterFilled(
                              text:
                                  "${jobController.jobSearchModel.value.minSalary ?? ""} ${jobController.jobSearchModel.value.minSalary != null && jobController.jobSearchModel.value.minSalary!.isNotEmpty && jobController.jobSearchModel.value.maxSalary != null && jobController.jobSearchModel.value.maxSalary!.isNotEmpty ? "-" : ""} ${jobController.jobSearchModel.value.maxSalary ?? ""}${jobController.jobSearchModel.value.minSalary != null && jobController.jobSearchModel.value.minSalary!.isNotEmpty && jobController.jobSearchModel.value.salaryType != null ? "/" : ""}${jobController.jobSearchModel.value.salaryType!.replaceAll("_", " ").capitalize ?? ""}",
                              onTap: () {
                                jobController.jobSearchModel.value.salaryType =
                                    null;
                                jobController.jobSearchModel.value.minSalary =
                                    null;
                                jobController.jobSearchModel.value.maxSalary =
                                    null;
                                jobController.update();
                                jobController.searchFromJobs();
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
            if (jobController.checkIfAnyJobSearchFilterApplied() == true)
              jobController.globalSearchJobList == null
                  ? const Expanded(
                      child: JobListViewShimmer(
                        totalItems: 5,
                      ),
                    )
                  : jobController.globalSearchJobList!.isEmpty
                      ? const Expanded(
                          child: NoDataFound(
                              title: "No Data Found ",
                              subTitle:
                                  "We cannot find any matches for you search term"),
                        )
                      : Expanded(
                          child: ListView.builder(
                              itemCount:
                                  jobController.globalSearchJobList?.length ??
                                      0,
                              shrinkWrap: false,
                              controller:
                                  jobController.jobSearchScrollController,
                              physics: const ScrollPhysics(),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16.w, vertical: 16.h),
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    jobController.getJobDetailRequest(
                                        jobController
                                                .globalSearchJobList?[index]
                                                .id ??
                                            0);
                                    Get.toNamed(routeManageJobDetails);
                                  },
                                  child: CommonJobCard(
                                      isPrivate:
                                          fromPrivate == false ? false : true,
                                      title: jobController
                                              .globalSearchJobList?[index]
                                              .title ??
                                          "",
                                      cityState:
                                          "${jobController.globalSearchJobList?[index].city?.name ?? ""} , ${jobController.globalSearchJobList?[index].state?.state ?? ""} · ${postTimeFormat(jobController.globalSearchJobList?[index].createdAt ?? DateTime.now().toString())} ",
                                      field: jobController
                                              .globalSearchJobList?[index]
                                              .jobCategory
                                              ?.replaceAll("_", " ")
                                              .capitalize ??
                                          "",
                                      salary:
                                          "${jobController.globalSearchJobList?[index].minSalary}-${jobController.globalSearchJobList?[index].maxSalary}/ ${jobController.globalSearchJobList?[index].salaryType?.replaceAll("_", " ").capitalize}",
                                      jobType: jobController
                                              .globalSearchJobList?[index]
                                              .jobType
                                              ?.replaceAll("_", " ")
                                              .capitalize ??
                                          "",
                                      userName: jobController
                                              .globalSearchJobList?[index]
                                              .user
                                              ?.firstName ??
                                          "",
                                      userImage: jobController.globalSearchJobList?[index].user?.profileImage ?? "",
                                      applyOnTap: () {}),
                                );
                              }))
          ],
        ),
      );
    });
  }
}
