import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/follow_unfollow_data_controller.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/timeline_models/poll_answer_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/not_logged_in/not_logged_in_widget.dart';
import 'package:select_elect/screens/components/shimmer/post_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/screens/home/polls/sampl_poll.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class HomeNewsFeed extends StatelessWidget {
  const HomeNewsFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationController>(builder: (notificationCon) {
      return GetBuilder<HomeController>(builder: (homeController) {
        if (Get.find<UserController>().isGuest.isFalse) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: customAppBar(
              showBackButton: false,
              title: AppTexts.home,
              titleSpacing: 16.w,
              centerTitle: false,
              // leadingWidget: GestureDetector(
              //   onTap: () {
              //     _key.currentState?.openDrawer();
              //   },
              //   child: Row(
              //     crossAxisAlignment: CrossAxisAlignment.center,
              //     children: [
              //       WidgetSpacer(
              //         width: 3.w,
              //       ),
              //       IconButton(
              //         onPressed: null,
              //         icon: SvgPicture.asset(
              //           AppAssets.menuBurgerSvg,
              //           width: 16.w,
              //           height: 20.w,
              //           fit: BoxFit.contain,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              actions: [
                CommonIconButton(
                  onTap: () {
                    Get.find<DiscoverSearchController>()
                        .animateSearchTabToRelatedTab(PageTypeEnums.Post);
                    Get.find<DiscoverSearchController>().isGeneralSearch.value = true;
                    Get.find<DiscoverSearchController>().searchController.clear();
                    Get.find<DiscoverSearchController>().update();
                    Get.toNamed(routeSearch, arguments: true);
                  },
                  svg: AppAssets.search,
                  showBorder: false,
                ),
                CommonIconButton(
                  onTap: () {
                    Get.find<HomeController>().compareList.clear();
                    if (Get.find<HomeController>().comparePoliticiansListing?.isEmpty ?? true) {
                      Get.find<HomeController>().getPoliticiansToCompare(
                          Get.find<HomeController>().localCompareFilters,
                          updatePage: false);
                    }
                    Get.toNamed(routeProfileCompare);
                  },
                  svg: AppAssets.compare,
                  showBorder: false,
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    CommonIconButton(
                      onTap: () {
                        Get.toNamed(routeNotificationScreen);
                        notificationCon.getNotificationsListingRequest();
                        Get.find<UserController>().getUserAllPagesRequest();
                      },
                      svg: AppAssets.bellDarker,
                      showBorder: false,
                    ),
                    if ((notificationCon.notifications
                                ?.where(
                                    (element) => element.status == NotificationStatuses.unread.name)
                                .toList()
                                .length ??
                            0) >
                        0)
                      Positioned(
                        right: 8.w,
                        top: 20.h,
                        child: Container(
                          width: 8.h,
                          height: 8.h,
                          decoration: const BoxDecoration(
                              color: AppColors.statesError500, shape: BoxShape.circle),
                        ),
                      )
                  ],
                ),
                WidgetSpacer(
                  width: 10.w,
                )
                // AppBarActionButton(onTap: () {}, svg: AppAssets.chatIcon),
                ///TODO for the time being we are hiding chat icon from home but in future it will be functional
              ],
            ),
            body: RefreshIndicator(
              onRefresh: () async {
                await homeController.getNewsFeedListingRequest(updatePage: false);
              },
              child: Column(
                children: [
                  ///TODO for now we are hiding verify email pop up in future we will show it and make it functional
                  // HomeWarningMSG(
                  //   showSecondaryText: false,
                  //   closeOnTap: () {
                  //     homeController.closeHomePopUp(true);
                  //   },
                  // ),
                  Expanded(
                      child: Container(
                    color: AppColors.generalPlaceHolder.withOpacity(0.3),
                    child: Column(
                      children: [
                        Container(
                          decoration: const BoxDecoration(
                            color: AppColors.background,
                            boxShadow: [
                              BoxShadow(
                                  offset: Offset(0, 1),
                                  color: AppColors.generalBG,
                                  blurRadius: 0.5,
                                  spreadRadius: 0.4)
                            ],
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                UserAvatar(
                                  radius: 20.h,
                                  imagePath:
                                      Get.find<UserController>().userModel.value.profileImage,
                                  errorText: Get.find<UserController>().userModel.value.firstName !=
                                          null
                                      ? splitFullNameToFirstAndLastName(
                                          "${Get.find<UserController>().userModel.value.firstName!} ${Get.find<UserController>().userModel.value.lastName!}")
                                      : null,
                                ),
                                WidgetSpacer(
                                  width: 12.w,
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      Util().createPostOrPoll(
                                          Get.find<UserController>().userModel.value.id!,
                                          PageTypeEnums.User,
                                          TimelineTypeEnums.UserTimeline);
                                    },
                                    child: CommonTextFieldNewWithLabel(
                                      showLabel: false,
                                      borderRadius: 80.r,
                                      enabled: false,
                                      hintText: AppTexts.whatIsOnYourMind,
                                      onSaved: (value) {
                                        ///TODO of search on saved
                                      },
                                      validator: (value) {
                                        ///TODO of search field validator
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
                        if (homeController.newsFeedListing == null)
                          const Expanded(
                            child: NewsFeedListingShimmer(
                              totalCount: 8,
                            ),
                          )
                        else if (homeController.newsFeedListing!.isEmpty)

                          ///no politician
                          ///found widget
                          Expanded(
                            child: Align(
                                alignment: Alignment.center,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                                  child: NoDataFound(
                                    title: "No posts found",
                                    subTitle: "No posts found yet",
                                    showRefreshButton: true,
                                    refreshOnTap: () async {
                                      homeController.newsFeedListing = null;
                                      homeController.update();
                                      await homeController.getNewsFeedListingRequest(
                                          updatePage: false);
                                    },
                                  ),
                                )),
                          )
                        else
                          Expanded(
                            flex: 9,
                            child: ListView.builder(
                                controller: homeController.newsFeedScrollController,
                                itemCount: homeController.newsFeedListing?.length ?? 0,
                                physics: const ClampingScrollPhysics(),
                                padding: EdgeInsets.symmetric(vertical: 4.h),
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(vertical: 4.h),
                                    child: NewsFeedWidget(
                                      index: index,
                                      fromProfile: false,
                                      showCreatedBy: true,
                                      timelineTypeEnum: TimelineTypeEnums.Newsfeed,
                                      globalTimelineModel: homeController.newsFeedListing![index],
                                      title: returnNameForPost(
                                          homeController.newsFeedListing?[index].user),
                                      isLiked: homeController.newsFeedListing?[index].isLiked,
                                      captionReadLessOnTap: () {
                                        homeController.readLessPostCaption(
                                            homeController.newsFeedListing?[index]);
                                      },
                                      captionReadMoreOnTap: () {
                                        homeController.readMorePostCaption(
                                            homeController.newsFeedListing?[index]);
                                      },
                                      likeOnTap: () {
                                        if (homeController.newsFeedListing?[index].isLiked ==
                                            true) {
                                          homeController.unlikeAPost(
                                              homeController.newsFeedListing![index].id!);
                                        } else {
                                          homeController.likeAPost(
                                              homeController.newsFeedListing![index].id!);
                                        }
                                      },
                                      followOnTap: () async {
                                        GeneralResponseModel? response =
                                            await Get.find<FollowUnFollowDataController>()
                                                .followUnFollowOnTap(
                                                    homeController.newsFeedListing![index].user!,
                                                    FollowablePlaces.newsFeedListing,
                                                    pageType: PageTypeEnums.Post);
                                        if (response?.status?.success == true) {
                                          homeController.newsFeedListing![index].user?.isFollowed =
                                              true;
                                          homeController.update();
                                        }
                                      },
                                      onPageChanged: (int page) {
                                        homeController.newsFeedListing?[index].currentVisibleMedia =
                                            page + 1;
                                        homeController.update();
                                      },
                                      onVote: (PollOption pollOption) async {
                                        int id = Get.find<HomeController>().findVotedAnswerId(
                                            homeController
                                                .newsFeedListing![index].pollModel!.poleAnswers!);
                                        GeneralResponseModel? response =
                                            await Get.find<CommonApiController>().voteOnPoll(
                                                Get.find<UserController>().userModel.value.id!,
                                                homeController
                                                    .newsFeedListing![index].pollModel!.id!,
                                                int.parse(pollOption.id.toString()));
                                        if (id == 0) {
                                          if (response?.status?.success == true) {
                                            PoleAnswers poleAnswer = homeController
                                                .newsFeedListing![index].pollModel!.poleAnswers!
                                                .where((element) =>
                                                    element.id.toString() == pollOption.id)
                                                .toList()
                                                .first;
                                            poleAnswer.votesCount = poleAnswer.votesCount! + 1;
                                            poleAnswer.isVoted = 1;
                                            homeController.newsFeedListing![index].votesCount =
                                                homeController.newsFeedListing![index].votesCount! +
                                                    1;
                                          }
                                        } else {
                                          PoleAnswers votedAnswer = homeController
                                              .newsFeedListing![index].pollModel!.poleAnswers!
                                              .where((element) => element.id == id)
                                              .toList()
                                              .first;
                                          votedAnswer.votesCount = votedAnswer.votesCount! - 1;
                                          votedAnswer.isVoted = 0;
                                          PoleAnswers poleAnswer = homeController
                                              .newsFeedListing![index].pollModel!.poleAnswers!
                                              .where((element) =>
                                                  element.id.toString() == pollOption.id)
                                              .toList()
                                              .first;
                                          poleAnswer.votesCount = poleAnswer.votesCount! + 1;
                                          poleAnswer.isVoted = 1;
                                        }
                                        homeController.update();
                                      },
                                    ),
                                  );
                                }),
                          ),
                        if (homeController.isLoadingMoreData)
                          Expanded(
                              flex: 2,
                              child: Center(
                                child: Util().loadingStateForListing(context),
                              ))
                      ],
                    ),
                  ))
                ],
              ),
            ),
          );
        } else {
          return const NotLoggedIn();
        }
      });
    });
  }
}
