import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_search_item/common_search_tile.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/search_text_field.dart';
import 'package:select_elect/screens/discover/search_tabs/search_candidate.dart';
import 'package:select_elect/screens/discover/search_tabs/search_people.dart';
import 'package:select_elect/screens/discover/search_tabs/search_post.dart';
import 'package:select_elect/utils/extra_function.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(builder: (searchController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            titleWidget: SearchTextField(
                focusNode: searchController.focusNodes.value,
                controller: searchController.searchController,
                hintText: "Search....",
                fillColor: AppColors.generalBG,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                onSaved: (value) {
                  ///TODO of email on saved
                },
                prefixSvg: AppAssets.search,
                suffixSvg: AppAssets.cross,
                suffixIconColor: searchController.searchController.text != ""
                    ? AppColors.generalPrimary
                    : Colors.transparent,
                suffixOnTap: () {
                  searchController.searchController.clear();
                  searchController.update();
                },
                validator: (value) {},
                onChanged: (value) {
                  if (value != null && value.isNotEmpty) {
                    searchController.updateShowSearchSuggestion(false);
                  } else {
                    searchController.updateShowSearchSuggestion(true);
                  }
                },
                filled: true),
            elevation: 4,
            actions: [
              WidgetSpacer(
                width: 16.w,
              )
            ]),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              searchController.searchController.text == ""
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WidgetSpacer(
                          height: 20.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppTexts.recent,
                                style: AppTextStyle.headingH6,
                              ),
                              GestureDetector(
                                onTap: () {
                                  // Get.toNamed(routeDiscoverMore);
                                },
                                child: Text(
                                  AppTexts.seeAll,
                                  style: AppTextStyle.bodySmallBold
                                      .copyWith(color: AppColors.secondary500),
                                ),
                              )
                            ],
                          ),
                        ),
                        ListView.builder(
                          itemCount: 4,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return CommonSearchTile(
                              searchText: "John Oliver",
                              onTap: () {},
                              isRecent: index == 4 - 1 ? true : false,
                              imageUrl: index == 4 - 2
                                  ? "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cGVyc29ufGVufDB8fDB8fHww&w=1000&q=80"
                                  : null,
                            );
                          },
                        )
                      ],
                    )
                  : DefaultTabController(
                      length: 7,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 70.h,
                            child: commonTabBar(searchTabs,
                                isScrollable: true,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16.w, vertical: 12.h)),
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 16.h),
                            color: AppColors.background,
                            height: MediaQuery.of(context).size.height,
                            child: TabBarView(
                              children: [
                                SearchPost(),
                                SearchCandidate(),
                                SearchPeople(),
                                Container(),
                                Container(),
                                Container(),
                                Container(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ],
          ),
        ),
      );
    });
  }
}
