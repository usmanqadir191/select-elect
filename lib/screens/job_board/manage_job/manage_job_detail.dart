import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/shimmer/job_detail_shimmer.dart';
import 'package:select_elect/screens/job_board/manage_job/job_details_tab/applicants_tab.dart';
import 'package:select_elect/screens/job_board/manage_job/job_details_tab/job_details_tab.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ManageJobDetails extends StatelessWidget {
  const ManageJobDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Scaffold(
        appBar: customAppBar(
            title: jobController.myJobDetail?.title ?? "",
            centerTitle: false,
            actions: [
              CommonPopUpMenuButton(
                items: const [
                  [AppTexts.share, AppAssets.share1],
                  [AppTexts.copyLink, AppAssets.copyLinkWhite],
                  [AppTexts.deleteJob, AppAssets.delete],
                ],
                onSelected: (value) async {
                  if (value == 0) {
                    await shareIndent("Joseph R.Biden", "text");
                  } else if (value == 1) {
                    FlutterClipboard.copy('Joseph R.Biden').then((value) {
                      Util.showToast("Copied");
                    });
                  } else if (value == 2) {
                    await jobController
                        .deleteJobRequest(jobController.myJobDetail?.id ?? 0);
                  }
                },
              ),
            ]),
        body: DefaultTabController(
          length: 2,
          child: Column(
            children: [
              commonTabBar(manageJobDetailTabs,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: TabBarView(
                    children: [
                      jobController.myJobDetail == null
                          ? const JobDetailShimmer()
                          : const JobDetailTab(),
                      const ApplicantsTab(),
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
