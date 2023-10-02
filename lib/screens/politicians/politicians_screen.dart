import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/politician_name_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/discover/discover_more.dart';
import 'package:select_elect/screens/politicians/following_politicians_listing.dart';
import 'package:select_elect/screens/politicians/my_politicians_listing.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticiansScreen extends StatelessWidget {
  const PoliticiansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansCon) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            title: AppTexts.politicians,
            centerTitle: false,
            actions: [
              CommonIconButton(
                onTap: () {
                  politiciansCon.localPoliticianModel.value =
                      AddPoliticianMD(politicianNames: PoliticianNameMD());
                  politiciansCon.dobController.clear();
                  politiciansCon.update();
                  Get.toNamed(routeIntroducePolitician);
                },
                svg: AppAssets.add,
                showBorder: false,
                iconColor: AppColors.generalPrimary,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
              )
            ]),
        body: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              commonTabBar(politiciansTab,
                  controller: politiciansCon.tabController,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: TabBarView(
                    controller: politiciansCon.tabController,
                    children: [
                      const FollowingPoliticiansListing(),
                      const MyPoliticiansListing(),
                      DiscoverMore(
                        type: PageTypeEnums.Politician.name,
                        hideAppBar: true,
                      ),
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
