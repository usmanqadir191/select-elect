import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_icon.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ViewIssueScreen extends StatelessWidget {
  final int index;

  const ViewIssueScreen({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IssuesController>(builder: (issueController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
          title: "",
          centerTitle: false,
          scrollUnderElevation: 0.0,
          actions: [
            GestureDetector(
              onTap: () {},
              child: Container(
                margin: EdgeInsets.only(right: 4.w, left: 12.w),
                child: SvgPicture.asset(
                  AppAssets.search,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Util().issueSortPostBy();
              },
              child: Container(
                margin: EdgeInsets.only(right: 4.w, left: 12.w),
                child: SvgPicture.asset(
                  AppAssets.settingSlider,
                ),
              ),
            ),
            CommonPopUpMenuButton(
              items: const [
                [AppTexts.share, AppAssets.share1],
                [AppTexts.copyLink, AppAssets.copyLinkWhite],
              ],
              onSelected: (value) async {
                if (value == 0) {
                  await shareIndent("Joseph R.Biden", "text");
                } else if (value == 1) {
                  FlutterClipboard.copy('Joseph R.Biden').then((value) {
                    Util.showToast("Copied");
                  });
                }
              },
            ),
            WidgetSpacer(
              width: 8.w,
            ),
          ],
        ),
        floatingActionButton: GestureDetector(
          onTap: () {
            Util().createPostOrPoll(
                issueController
                    .issueDetailsList[index].issueDetails!.page!.user!.id!,
                PageTypeEnums.Issue,
                TimelineTypeEnums.IssueTimeline);
          },
          child: Container(
            height: 56.w,
            width: 56.w,
            decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary700.withOpacity(0.3),
                    offset: const Offset(0, 12),
                    blurRadius: 40,
                    spreadRadius: 0,
                  )
                ]),
            child: SvgPicture.asset(
              AppAssets.add,
              height: 20.h,
              width: 20.h,
              fit: BoxFit.scaleDown,
            ),
          ),
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            await issueController.getIssueTimeline(issueController
                .issueDetailsList.last.issueDetails!.page!.user!.id!);
          },
          child: SingleChildScrollView(
            controller:
                issueController.issueDetailsList[index].issueTimelineScrollCon,
            child: Container(
              color: AppColors.generalPlaceHolder.withOpacity(0.3),
              child: Column(
                children: [
                  Container(
                    color: AppColors.background,
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonCacheNetworkIcon(
                          imgUrl: '',
                          height: 48.h,
                          width: 32.h,
                          bgHeight: 64.w,
                          bgWidth: 64.w,
                          boxFit: BoxFit.contain,
                          errorImg: "assets/images/issue.png",
                        ),
                        WidgetSpacer(
                          width: 16.w,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            WidgetSpacer(
                              height: 10.h,
                            ),
                            Text(
                              issueController.issueDetailsList.last.issueDetails
                                      ?.title ??
                                  "",
                              style: AppTextStyle.headingsH5,
                            ),
                            WidgetSpacer(
                              height: 8.h,
                            ),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    issueController.updateStatInfoTab(0);
                                    Get.toNamed(routeViewIssueStats);
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        issueController
                                                .issueDetailsList
                                                .last
                                                .issueDetails
                                                ?.page
                                                ?.user
                                                ?.followersCount
                                                ?.toString() ??
                                            "0",
                                        style: AppTextStyle.bodyNormalBold
                                            .copyWith(
                                                fontSize: 16.sp,
                                                color:
                                                    AppColors.generalPrimary),
                                      ),
                                      Text(
                                        AppTexts.follower,
                                        style: AppTextStyle.captionRegular
                                            .copyWith(
                                                fontSize: 12.sp,
                                                color:
                                                    AppColors.generalSecondary),
                                      ),
                                    ],
                                  ),
                                ),
                                WidgetSpacer(
                                  width: 16.w,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    issueController.updateStatInfoTab(1);
                                    Get.toNamed(routeViewIssueStats);
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "3.4k",
                                        style: AppTextStyle.bodyNormalBold
                                            .copyWith(
                                                fontSize: 16.sp,
                                                color:
                                                    AppColors.generalPrimary),
                                      ),
                                      Text(
                                        AppTexts.peopleAreTalkingAboutThis,
                                        style: AppTextStyle.captionRegular
                                            .copyWith(
                                                fontSize: 12.sp,
                                                color:
                                                    AppColors.generalSecondary),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            WidgetSpacer(
                              height: 8.h,
                            ),
                            // Text(
                            //   "Federal",
                            //   style: AppTextStyle.captionRegular
                            //       .copyWith(color: AppColors.generalSecondary),
                            // ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Container(
                    color: AppColors.background,
                    padding:
                        EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                    child: Row(
                      children: [
                        Expanded(
                          child: MainButton(
                              title: AppTexts.follow,
                              isActive: true,
                              titleStyle: AppTextStyle.bodySmallBold
                                  .copyWith(color: AppColors.background),
                              onTap: () {}),
                        ),
                        WidgetSpacer(
                          width: 8.w,
                        ),
                        CommonIconButton(svg: AppAssets.linkSvg, onTap: () {}),
                      ],
                    ),
                  ),
                  Container(
                    color: AppColors.background,
                    padding:
                        EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
                    child: Text(
                      "This page may contain issues like high cost of care, lack of insurance coverage, poor amenable mortality rates, lack of transparency etc",
                      style: AppTextStyle.bodyNormalRegular,
                    ),
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  Container(
                    color: AppColors.background,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 12.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ClipOval(
                            child: CustomCachedNetworkImage(
                              imgUrl:
                                  'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGh1bWFufGVufDB8fDB8fHww&auto=format&fit=crop&w=800&q=60',
                              height: 40.w,
                              width: 40.w,
                            ),
                          ),
                          WidgetSpacer(
                            width: 12.w,
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                // Get.toNamed(routeCreatePost);
                              },
                              child: CommonTextFieldNewWithLabel(
                                showLabel: false,
                                borderRadius: 80.r,
                                enabled: false,
                                hintText: AppTexts.writeRelatedToIssue,
                                onSaved: (value) {
                                  ///TODO of search on saved
                                },
                                validator: (value) {
                                  ///TODO of write related to issue validator
                                  return null;
                                },
                                outerLabelText: '',
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  ListView.builder(
                      itemCount: 10,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 4.h),
                          child: NewsFeedWidget(
                            index: index,
                            isIssue: true,
                            timelineTypeEnum: TimelineTypeEnums.IssueTimeline,
                            isLocked: false,
                            fromProfile: true,
                            issueTxt: "Healthcare",
                            title: index % 2 == 0 ? "Corry Skiner" : null,
                          ),
                        );
                      }),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
