import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_search_item/common_search_tile.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/search_text_field.dart';
import 'package:select_elect/screens/discover/search_tabs/search_candidate.dart';
import 'package:select_elect/screens/discover/search_tabs/search_event.dart';
import 'package:select_elect/screens/discover/search_tabs/search_people.dart';
import 'package:select_elect/screens/discover/search_tabs/search_post.dart';
import 'package:select_elect/utils/extra_function.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({
    super.key,
  });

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
              fillColor: AppColors.generalBG1,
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
              validator: (value) {
                return null;
              },
              onChanged: (value) {
                if (value != null && value.isNotEmpty) {
                  searchController.discoverSearchModel = null;
                  searchController.update();
                  EasyDebounce.debounce(
                      'my-debounce', // <-- An ID for this particular debouncer
                      const Duration(seconds: 1), // <-- The debounce duration
                      () => searchController.getDiscoverMainData(
                          searchText: value.trimRight(),
                          isGeneralSearch:
                              searchController.isGeneralSearch.value) // <-- The target method
                      );
                }
              },
              filled: true),
          onLeadingTap: () {
            searchController.searchController.clear();
            searchController.update();
            Get.back();
          },
          elevation: 0,
          scrollUnderElevation: 3.0,
          actions: [
            WidgetSpacer(
              width: 16.w,
            )
          ],
          // bottom:
        ),
        body: DefaultTabController(
          length: 8,
          child: searchController.searchController.text != ""
              ? Column(
                  children: [
                    SizedBox(
                      height: 70.h,
                      child: commonTabBar(searchTabs,
                          isScrollable: true,
                          controller: searchController.searchTabsController,
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h)),
                    ),
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(top: 8.h),
                        color: AppColors.background,
                        height: MediaQuery.of(context).size.height,
                        child: TabBarView(
                          controller: searchController.searchTabsController,
                          children: [
                            const SearchPost(),
                            SearchCandidate(
                                pageType: PageTypeEnums.Politician.name,
                                isGeneral: searchController.isGeneralSearch.value),
                            SearchPeople(
                              isGeneral: searchController.isGeneralSearch.value,
                            ),
                            SearchCandidate(
                              pageType: PageTypeEnums.Organization.name,
                              isGeneral: searchController.isGeneralSearch.value,
                            ),
                            SearchCandidate(
                              pageType: PageTypeEnums.Political_Party.name.replaceAll("_", " "),
                              isGeneral: searchController.isGeneralSearch.value,
                            ),
                            SearchCandidate(
                              pageType: PageTypeEnums.Business.name,
                              isGeneral: searchController.isGeneralSearch.value,
                            ),
                            SearchCandidate(
                              pageType: PageTypeEnums.Issue.name,
                              isGeneral: searchController.isGeneralSearch.value,
                            ),
                            // const JobSearch(),
                            SearchEvent(
                              isGeneral: searchController.isGeneralSearch.value,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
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
                              searchController.deleteAllSearchQueries();
                            },
                            child: Text(
                              AppTexts.clearAll,
                              style: AppTextStyle.bodySmallBold
                                  .copyWith(color: AppColors.secondary500),
                            ),
                          )
                        ],
                      ),
                    ),
                    WidgetSpacer(
                      height: 8.h,
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: searchController.searchQueries.length,
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemBuilder: (context, index) {
                          return CommonSearchTile(
                            searchText: searchController.searchQueries[index],
                            onTap: () {
                              searchController.searchController.text =
                                  searchController.searchQueries[index];
                              searchController.discoverSearchModel = null;
                              searchController.update();
                              searchController.getDiscoverMainData(
                                  searchText: searchController.searchQueries[index]);
                            },
                            isRecent: index == 4 - 1 ? true : false,
                            imageUrl: null,
                            removeOnTap: () {
                              searchController.removeSearchQueryFromHive(index);
                            },
                          );
                        },
                      ),
                    )
                  ],
                ),
        ),
      );
    });
  }
}
