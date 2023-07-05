import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/select_elect/home/home_find_ballot/home_find_ballot.dart';
import 'package:select_elect/screens/select_elect/home/component/home_warning_msg.dart';
import 'package:select_elect/utils/extra_function.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  bool closeMsg = false;
  @override
  void initState() {
    _tabController = TabController(
      length: tabs.length,
      vsync: this,
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
        showBackButton: false,
        title: AppTexts.home,
        titleSpacing: 16.w,
        centerTitle: false,
        actions: [
          SvgPicture.asset(
            AssetNames.search,
          ),
          sizeW16sp
        ],
        // bottom:
      ),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            TabBar(
              controller: _tabController,
              indicatorWeight: 1,
              isScrollable: false,
              indicatorColor: AppColors.secondary500,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.generalSecondary,
              labelPadding: EdgeInsets.symmetric(horizontal: 9.w),
              labelStyle: AppTextStyle.bodySmallMedium
                  .copyWith(color: AppColors.primary, fontSize: 14.sp),
              unselectedLabelStyle: AppTextStyle.bodyNormalRegular
                  .copyWith(color: AppColors.generalSecondary, fontSize: 14.sp),
              tabs: tabs,
            ),
            closeMsg == false
                ? HomeWarningMSG(
                    showSecondaryText: true,
                    closeOnTap: () {
                      setState(() {
                        log("close");
                        closeMsg = true;
                        log(closeMsg.toString());
                      });
                    },
                  )
                : const SizedBox(),
            Expanded(
              child: Container(
                color: AppColors.background,
                padding: EdgeInsets.only(top: 16.h),
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    HomeFindBallot(),
                    Container(),
                    Container(),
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
