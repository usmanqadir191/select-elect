import 'dart:math' as math;
import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/follow_unfollow_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/like_unlike_data_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/local_report_model.dart';
import 'package:select_elect/screens/business/business_drawer.dart';
import 'package:select_elect/screens/business/products/products_listing.dart';
import 'package:select_elect/screens/business/timeline.dart';
import 'package:select_elect/screens/business/view_vendor_profile/component/vendor_stat.dart';
import 'package:select_elect/screens/business/view_vendor_profile/vendor_view_detail.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/shimmer/profile_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_image.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ViewVendorScreen extends StatelessWidget {
  final bool? isPrivateView;

  const ViewVendorScreen({super.key, this.isPrivateView});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
          title: "",
          centerTitle: false,
          scrollUnderElevation: 0.0,
          actions: [
            if (isPrivateView == true) const BusinessDrawer(),
            // GestureDetector(
            //   onTap: () {
            //     ///Todo :- uncomment -search and detailslisting implementation for business
            //     vendorController.getAllCategoryApi();
            //     Get.toNamed(routeProductSearch);
            //   },
            //   child: Padding(
            //     padding: EdgeInsets.only(right: 4.w, left: 4.w),
            //     child: SvgPicture.asset(
            //       AppAssets.search,
            //     ),
            //   ),
            // ),
            CommonPopUpMenuButton(
              items: isPrivateView!
                  ? [
                      [AppTexts.share, AppAssets.share1],
                      [AppTexts.copyLink, AppAssets.copyLinkWhite],
                      [AppTexts.editProfile, AppAssets.editPencilWhite]
                    ]
                  : [
                      [AppTexts.share, AppAssets.share1],
                      [AppTexts.copyLink, AppAssets.copyLinkWhite],
                      [AppTexts.block, AppAssets.blockSvgBlack],
                      [AppTexts.report, AppAssets.reportWhiteSvg]
                    ],
              onSelected: (value) async {
                if (value == 0) {
                  await shareIndent(
                      vendorController.vendorOrBusinessDetail?.name ?? " ",
                      "text");
                } else if (value == 1) {
                  FlutterClipboard.copy(
                          vendorController.vendorOrBusinessDetail?.name ?? " ")
                      .then((value) {
                    Util.showToast("Copied");
                  });
                } else if (value == 2) {
                  if (isPrivateView!) {
                    Get.toNamed(routeEditVendorProfile);
                  } else {
                    Util().blockUserPageDialog(
                        vendorController.vendorOrBusinessDetail!.page!.user!,
                        Get.find<UserController>().userModel.value.id!);
                  }
                } else {
                  Get.back();
                  Get.find<CommonApiController>().localReportModel =
                      LocalReportModel();
                  Get.find<CommonApiController>()
                          .localReportModel
                          ?.reportableId =
                      vendorController.vendorOrBusinessDetail!.page!.user!.id!;
                  Get.find<CommonApiController>()
                      .localReportModel
                      ?.reportableType = ReportTypeEnums.User.name;
                  Get.toNamed(routeReport);
                  Get.toNamed(routeReport,
                      arguments: {"reportFrom": AppTexts.vendor});
                }
              },
            ),
            WidgetSpacer(
              width: 8.w,
            ),
          ],
        ),
        body: vendorController.vendorOrBusinessDetail == null
            ? const ProfileShimmer()
            : vendorController.vendorOrBusinessDetail?.name == null
                ? const ProfileShimmer(
                    showDataNotFound: true,
                  )
                : DefaultTabController(
                    length: 3,
                    child: NestedScrollView(
                      controller: vendorController.scrollController,
                      floatHeaderSlivers: false,
                      headerSliverBuilder: (context, innerBoxIsScrolled) {
                        return [
                          // if (vendorController.vendorOrBusinessDetail?.page?.status ==
                          //         "non_verified" &&
                          //     isPrivateView!)
                          //   SliverToBoxAdapter(
                          //     child: Container(
                          //       color: AppColors.primary100,
                          //       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                          //       child: Row(
                          //         children: [
                          //           SvgPicture.asset(AppAssets.info),
                          //           WidgetSpacer(
                          //             width: 12.w,
                          //           ),
                          //           Text(
                          //             AppTexts.thisProfileUnderReview,
                          //             style: AppTextStyle.bodyNormalBold
                          //                 .copyWith(color: AppColors.primary),
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ),
                          SliverToBoxAdapter(
                            child: PoliticianProfileImage(
                              coverImage: vendorController
                                  .vendorOrBusinessDetail?.page?.bannerImage,
                              profile: vendorController
                                  .vendorOrBusinessDetail?.page?.profileImage,
                              errorImage: splitFullNameToFirstAndLastName(
                                  vendorController.vendorOrBusinessDetail?.page
                                          ?.displayName ??
                                      ""),
                              profilePicOnTap:
                                  vendorController.pickProfilePicture,
                              coverPicOnTap: vendorController.pickCoverPicture,
                              isPublicView: !(isPrivateView!),
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: WidgetSpacer(
                              height: 7.h,
                            ),
                          ),
                          SliverToBoxAdapter(
                              child: VendorStats(
                            vendorName:
                                vendorController.vendorOrBusinessDetail?.name ??
                                    "",
                            followers: vendorController.vendorOrBusinessDetail
                                    ?.page?.user?.followersCount
                                    .toString() ??
                                "0",
                            likes: vendorController
                                    .vendorOrBusinessDetail?.page?.likesCount
                                    ?.toString()
                                    .toString() ??
                                "0",
                            isLiked: vendorController
                                .vendorOrBusinessDetail?.page?.isLiked,
                            isFollowed: vendorController
                                .vendorOrBusinessDetail?.page?.user?.isFollowed,
                            followOnTap: () {
                              UserGlobal user = vendorController
                                  .vendorOrBusinessDetail!.page!.user!;
                              user.page =
                                  vendorController.vendorOrBusinessDetail?.page;
                              followUnFollowDataController.followUnFollowOnTap(
                                  user, FollowablePlaces.businessDetails,
                                  pageType: PageTypeEnums.Business,
                                  isGeneralSearch: false);
                            },
                            likeOnTap: vendorController.vendorOrBusinessDetail
                                        ?.page?.isLiked ==
                                    true
                                ? vendorController.unlikeButtonOnTap
                                : vendorController.likeButtonOnTap,
                            // editProfileOnTap: () {
                            //   Get.toNamed(routeEditVendorProfile);
                            // },
                            followerOnTap: () {
                              Get.find<FollowUnFollowDataController>()
                                  .businessFollowersCountOnTap(
                                      vendorController
                                          .vendorOrBusinessDetail!.page!,
                                      isPrivate: isPrivateView);
                            },
                            likesOnTap: () {
                              Get.find<LikeUnLikeDataController>()
                                  .businessLikesCountOnTap(
                                      vendorController
                                          .vendorOrBusinessDetail!.page!,
                                      isPrivate: isPrivateView);
                            },
                            isPrivateView: isPrivateView!,
                          )),
                          SliverPersistentHeader(
                            pinned: true,
                            floating: false,
                            delegate: _SliverAppBarDelegate(
                                maxHeight: 60.h,
                                minHeight: 60.h,
                                child: commonTabBar(businessProfileTab)),
                          ),
                        ];
                      },
                      body: Container(
                        color: AppColors.background,
                        child: Column(
                          children: [
                            Expanded(
                              child: TabBarView(
                                children: [
                                  const VendorViewDetailTab(),
                                  BusinessTimeLine(
                                    fromProfile: isPrivateView,
                                  ),
                                  ProductsListing(
                                    fromProfile: isPrivateView,
                                    fromRoute: false,
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
      );
    });
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  final double minHeight;
  final double maxHeight;
  final Widget child;

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => math.max(maxHeight, minHeight);

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
