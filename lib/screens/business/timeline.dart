import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/box_shadow.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

class BusinessTimeLine extends StatelessWidget {
  final bool? fromProfile;

  const BusinessTimeLine({super.key, this.fromProfile = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (businessController) {
      return Stack(
        children: [
          if (businessController.timelinePosts == null)
            const Column(
              children: [
                Expanded(
                  child: ListViewShimmer(
                    totalItems: 8,
                  ),
                ),
              ],
            )
          else if (businessController.timelinePosts!.isEmpty)

            ///no posts
            ///found widget
            Column(
              children: [
                Expanded(
                  child: Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: NoPoliticianExist(
                          title: AppTexts.noPostsHeading,
                          subTitle: fromProfile!
                              ? AppTexts.tapOnPlusButtonToCreatePost
                              : AppTexts.nothingPostedYetFromThisUser,
                        ),
                      )),
                ),
              ],
            )
          else
            Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      itemCount: businessController.timelinePosts?.length ?? 0,
                      physics: const ClampingScrollPhysics(),
                      shrinkWrap: false,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 8.h),
                          child: NewsFeedWidget(
                            fromProfile: true,
                            title: returnNameForPost(
                                businessController.timelinePosts?[index].user,
                                businessController.timelinePosts?[index].page),
                            globalTimelineModel:
                                businessController.timelinePosts?[index],
                            captionReadMoreOnTap: () {
                              // businessController.readMorePostCaption(
                              //     businessController.timelinePosts?[index]);
                            },
                            isLiked: businessController
                                .timelinePosts?[index].isLiked,
                            captionReadLessOnTap: () {
                              // businessController.readLessPostCaption(
                              //     businessController.timelinePosts?[index]);
                            },
                            likeOnTap: () {
                              businessController
                                          .timelinePosts?[index].isLiked ==
                                      true
                                  ? Get.find<HomeController>().unlikeAPost(
                                      businessController
                                          .timelinePosts![index].id!)
                                  : Get.find<HomeController>().likeAPost(
                                      businessController
                                          .timelinePosts![index].id!);
                            },
                            commentOnTap: () {
                              Get.toNamed(routeCommentsScreen,
                                  arguments:
                                      businessController.timelinePosts![index]);
                            },
                            pageTypeEnums: PageTypeEnums.Politician,
                          ),
                        );
                      }),
                ),
              ],
            ),
          if (fromProfile!)
            Positioned(
                bottom: 20.h,
                left: 0,
                right: 16.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      decoration:
                          BoxDecoration(shape: BoxShape.circle, boxShadow: [
                        CustomBoxShadow.boxShadow(
                            color: AppColors.primary700.withOpacity(
                              0.32,
                            ),
                            blurRadius: 40,
                            spreadRadius: 0,
                            offset: const Offset(0, 12)),
                      ]),
                      child: CommonIconButton(
                        onTap: () {
                          Get.find<HomeController>()
                                  .createPostModel
                                  .value
                                  .typeId =
                              businessController
                                  .vendorOrBusinessDetail?.page?.id!;
                          Get.find<HomeController>()
                              .createPostModel
                              .value
                              .type = PageTypeEnums.Page;
                          Get.find<HomeController>()
                              .createPostModel
                              .value
                              .pageType = PageTypeEnums.Politician;
                          Get.toNamed(routeCreatePost);
                        },
                        svg: AppAssets.add,
                        showBorder: false,
                        boxShape: BoxShape.circle,
                        iconSize: 20.h,
                        padding: EdgeInsets.all(18.h),
                        fillColor: AppColors.primary,
                        iconColor: AppColors.white,
                      ),
                    ),
                  ],
                ))
        ],
      );
    });
  }
}
