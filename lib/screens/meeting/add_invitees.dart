import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/meeting/add_invitees_tabs/invitees_tab.dart';
import 'package:select_elect/screens/meeting/add_invitees_tabs/persons_tab.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddInvites extends StatelessWidget {
  const AddInvites({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(title: AppTexts.addInvites, centerTitle: false, actions: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: MainButton(
              onTap: () async {
                //   Get.toNamed(routeAddInvitees);
              },
              padding: EdgeInsets.only(bottom: 3.h, left: 6.w, right: 6.w),
              textColor: AppColors.white,
              isActive: true,
              title: AppTexts.sendInvite),
        ),
      ]),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            commonTabBar(meetingInviteesTabs,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
            Expanded(
              child: Container(
                color: AppColors.background,
                child: const TabBarView(
                  children: [
                    PersonsTabs(),
                    InviteesTab(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
