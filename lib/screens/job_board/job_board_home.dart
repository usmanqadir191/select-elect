import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/shimmer/job_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/job_board/jobboard_home_tab/jobboard_applied.dart';
import 'package:select_elect/screens/job_board/jobboard_home_tab/jobboard_explore.dart';
import 'package:select_elect/screens/job_board/jobboard_home_tab/my_cv.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../components/no_data_exists.dart';

class JobBoardHome extends StatelessWidget {
  const JobBoardHome({super.key});

  // final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            title: AppTexts.jobBoard,
            centerTitle: false,
            actions: [
              AppBarActionButton(
                  onTap: () {
                    ///Todo :- uncomment - search
                    Get.toNamed(routeJobSearch, arguments: false);
                  },
                  svg: AppAssets.search),
              WidgetSpacer(
                width: 16.w,
              )
            ]),
        body: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              commonTabBar(userJobBoardTabs,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: TabBarView(
                    children: [
                      jobController.globalMyListOfJob == null
                          ? const Center(
                              child: JobListViewShimmer(
                              totalItems: 4,
                            ))
                          : jobController.globalMyListOfJob!.isEmpty
                              ? const NoDataFound(
                                  title: "No jobs founds", subTitle: "")
                              : const JobBoardExplore(),
                      const JobBoardApplied(),
                      const MyCV(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
