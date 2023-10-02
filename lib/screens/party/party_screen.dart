import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/discover/discover_more.dart';
import 'package:select_elect/screens/party/following_parties_listing.dart';
import 'package:select_elect/screens/party/party_listing.dart';
import 'package:select_elect/utils/extra_function.dart';

class PartyScreen extends StatelessWidget {
  final bool? isParty;

  const PartyScreen({super.key, this.isParty = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            title: isParty == true ? AppTexts.parties : AppTexts.organizations,
            centerTitle: false,
            actions: [
              CommonIconButton(
                onTap: () {
                  Get.toNamed(routeIntroParty, arguments: isParty);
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
                  // controller: partyController.tabController,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: TabBarView(
                    // controller: partyController.tabController,
                    children: [
                      const FollowingPartiesListing(),
                      const PartyListing(),
                      DiscoverMore(
                        type: isParty!
                            ? PageTypeEnums.Political_Party.name
                            : PageTypeEnums.Organization.name,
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
