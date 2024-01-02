import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_icon.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/shimmer/post_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/screens/home/polls/sampl_poll.dart';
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
            CommonIconButton(
                svg: AppAssets.search,
                showBorder: false,
                onTap: () {
                  Get.find<DiscoverSearchController>().isGeneralSearch.value =
                      true;
                  Get.toNamed(routeSearch);
                }),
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
            Get.find<HomeController>().createPostModel.value.globalIssueModel =
                issueController.issueDetailsList[index].issueDetails;
            Util().createPostOrPoll(
                issueController
                    .issueDetailsList[index].issueDetails!.page!.user!.id!,
                PageTypeEnums.Issue,
                TimelineTypeEnums.IssueTimeline,
                isIssue: true);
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
                            SizedBox(
                              width: 260.w,
                              child: Text(
                                issueController.issueDetailsList.last.issueDetails?.title ?? "",
                                style: AppTextStyle.headingsH5,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            WidgetSpacer(
                              height: 8.h,
                            ),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    // issueController.updateStatInfoTab(0);
                                    // Get.toNamed(routeViewIssueStats);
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
                                    // issueController.updateStatInfoTab(1);
                                    // Get.toNamed(routeViewIssueStats);
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        issueController.issueDetailsList.last
                                            .issueDetails!.peopleCount!
                                            .toString(),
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
                            title: issueController.issueDetailsList.last
                                        .issueDetails?.page?.user?.isFollowed ==
                                    true
                                ? AppTexts.unfollow
                                : AppTexts.follow,
                            isActive: true,
                            titleStyle: AppTextStyle.bodySmallBold
                                .copyWith(color: AppColors.background),
                            onTap: () {
                              UserGlobal user = issueController.issueDetailsList
                                  .last.issueDetails!.page!.user!;
                              user.page = issueController
                                  .issueDetailsList.last.issueDetails!.page!;
                              followUnFollowDataController.followUnFollowOnTap(
                                  user, FollowablePlaces.issueDetails,
                                  pageType: PageTypeEnums.Issue,
                                  isGeneralSearch: false);
                            },
                          ),
                        ),
                        WidgetSpacer(
                          width: 8.w,
                        ),
                        CommonIconButton(
                          svg: issueController.issueDetailsList.last
                                      .issueDetails?.page?.isLiked ==
                                  true
                              ? AppAssets.likedSvg
                              : AppAssets.linkSvg,
                          onTap: issueController.issueDetailsList.last
                                      .issueDetails?.page?.isLiked ==
                                  true
                              ? issueController.unlikeButtonOnTap
                              : issueController.likeButtonOnTap,
                        ),
                      ],
                    ),
                  ),
                  if (issueController.issueDetailsList[index].issueDetails
                          ?.issueDescription?.description !=
                      null)
                    Container(
                      width: Get.width,
                      color: AppColors.background,
                      padding:
                          EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
                      child: GeneralExpandableText(
                        max: (issueController
                                        .issueDetailsList[index]
                                        .issueDetails!
                                        .issueDescription
                                        ?.description
                                        ?.length ??
                                    0) >
                                150
                            ? 0.4
                            : 1,
                        lessOnTap: () {
                          issueController.issueDetailsList[index]
                                  .isDescriptionExpended =
                              !issueController.issueDetailsList[index]
                                  .isDescriptionExpended!;
                          issueController.update();
                        },
                        onTap: () {
                          issueController.issueDetailsList[index]
                                  .isDescriptionExpended =
                              !issueController.issueDetailsList[index]
                                  .isDescriptionExpended!;
                          issueController.update();
                        },
                        isExpanded: issueController
                            .issueDetailsList[index].isDescriptionExpended,
                        text: issueController.issueDetailsList[index]
                                .issueDetails?.issueDescription?.description ??
                            "",
                        lineHeight: 1.5,
                        mainTextStyle: AppTextStyle.bodyNormalRegular,
                        // seeTextStyle: AppTextStyle.bodyNormalRegular,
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
                            child: UserAvatar(
                              imagePath: Get.find<UserController>()
                                      .userModel
                                      .value
                                      .profileImage ??
                                  "",
                              imageType: "network",
                              errorText: getFirstLetterOfNames(
                                  Get.find<UserController>()
                                      .userModel
                                      .value
                                      .firstName!,
                                  Get.find<UserController>()
                                      .userModel
                                      .value
                                      .lastName!),
                              radius: 20.h,
                            ),
                          ),
                          WidgetSpacer(
                            width: 12.w,
                          ),
                          Expanded(
                            child: CommonTextFieldNewWithLabel(
                              showLabel: false,
                              borderRadius: 80.r,
                              enabled: true,
                              readOnly: true,
                              hintText: AppTexts.writeRelatedToIssue,
                              onTap: () {
                                Get.find<HomeController>()
                                        .createPostModel
                                        .value
                                        .globalIssueModel =
                                    issueController
                                        .issueDetailsList[index].issueDetails;
                                Util().createPostOrPoll(
                                    issueController.issueDetailsList[index]
                                        .issueDetails!.page!.user!.id!,
                                    PageTypeEnums.Issue,
                                    TimelineTypeEnums.IssueTimeline,
                                    isIssue: true);
                              },
                              outerLabelText: '',
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  if (issueController.issueDetailsList.isNotEmpty &&
                      issueController.issueDetailsList.last.issueTimeline ==
                          null)
                    const NewsFeedListingShimmer(
                      totalCount: 8,
                    )
                  else if (issueController.issueDetailsList.isNotEmpty &&
                      (issueController
                              .issueDetailsList.last.issueTimeline?.isEmpty ??
                          true))

                    ///no posts
                    ///found widget
                    Container(
                      color: AppColors.background,
                      width: Get.width,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 150.h),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            NoDataFound(
                              title: "No posts found",
                              subTitle: "No posts found yet",
                              showRefreshButton: true,
                              refreshOnTap: () async {
                                issueController
                                    .issueDetailsList.last.issueTimeline = null;
                                issueController.update();
                                await issueController.getIssueTimeline(
                                    issueController.issueDetailsList.last
                                        .issueDetails!.page!.user!.id!,
                                    updatePage: false);
                              },
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                        itemCount: issueController.issueDetailsList[index]
                                .issueTimeline?.length ??
                            0,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 4.h),
                            child: NewsFeedWidget(
                              index: index,
                              isIssue: false,
                              timelineTypeEnum: TimelineTypeEnums.IssueTimeline,
                              isLocked: false,
                              fromProfile: true,
                              showCreatedBy: issueController.isShowCreatedBy(
                                  index,
                                  issueController.issueDetailsList.last
                                      .issueTimeline![index].user!.id!),
                              pageTypeEnums: PageTypeEnums.Issue,
                              globalTimelineModel: issueController
                                  .issueDetailsList.last.issueTimeline![index],
                              title:
                                  issueController.getTitleForIssuePost(index),
                              captionReadLessOnTap: () {
                                issueController.issueDetailsList.last
                                    .issueTimeline![index].isExpanded = false;
                                issueController.update();
                              },
                              isLiked: issueController.issueDetailsList.last
                                  .issueTimeline![index].isLiked,
                              likeOnTap: () {
                                issueController.likeUnlikeAPost(
                                    issueController.issueDetailsList.last
                                        .issueTimeline![index].id!,
                                    index);
                              },
                              captionReadMoreOnTap: () {
                                issueController.issueDetailsList.last
                                    .issueTimeline![index].isExpanded = true;
                                issueController.update();
                              },
                              onVote: (PollOption option) {
                                issueController.voteOnAnIssueTimelinePost(
                                    index, option);
                              },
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
