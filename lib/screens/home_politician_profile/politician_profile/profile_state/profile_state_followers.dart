import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';

class ProfileStateFollowers extends StatelessWidget {
  final bool? isFollowers;

  const ProfileStateFollowers({super.key, this.isFollowers = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatesController>(builder: (statesController) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        child: Column(
          children: [
            WidgetSpacer(
              height: 8.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "${isFollowers! ? statesController.followers?.length ?? 0 : statesController.followings?.length ?? 0} ${isFollowers! ? AppTexts.followers : AppTexts.following}",
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 18.h,
            ),
            if (isFollowers!
                ? statesController.followers == null
                : statesController.followings == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 8,
                ),
              )
            else if (isFollowers!
                ? statesController.followers == []
                : statesController.followings == [])
              const Center(
                child: NoPoliticianExist(
                  title: "No Followers found",
                  subTitle:
                      "You don't have any followers yet, Complete your profile to reach more people",
                ),
              ),
            if (isFollowers!
                ? statesController.followers?.isNotEmpty ?? false
                : statesController.followings?.isNotEmpty ?? false)
              Expanded(
                child: ListView.builder(
                  controller: isFollowers!
                      ? statesController.followersScrollController
                      : statesController.followingsScrollController,
                  itemCount: isFollowers!
                      ? statesController.followers?.length ?? 0
                      : statesController.followings?.length ?? 0,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 12.h),
                      child: UsersListItemWidget(
                        imagePath: isFollowers!
                            ? (statesController.followers?[index].followerable
                                    ?.profileImage ??
                                "")
                            : statesController
                                        .followings?[index].followableUser !=
                                    null
                                ? (statesController.followings?[index]
                                        .followableUser?.profileImage ??
                                    "")
                                : (statesController.followings?[index]
                                        .followablePage?.profileImage ??
                                    ""),
                        title: isFollowers!
                            ? "${statesController.followers?[index].followerable?.firstName ?? ""} ${statesController.followers?[index].followerable?.lastName ?? ""}"
                            : statesController
                                        .followings?[index].followableUser !=
                                    null
                                ? "${statesController.followings?[index].followableUser?.firstName ?? ""} ${statesController.followings?[index].followableUser?.lastName ?? ""}"
                                : statesController.followings?[index]
                                        .followablePage?.displayName ??
                                    "",
                        subTitle: isFollowers!
                            ? (statesController
                                    .followers?[index].followerable?.address ??
                                PageTypeEnums.User.name)
                            : statesController
                                        .followings?[index].followableUser !=
                                    null
                                ? PageTypeEnums.User.name
                                : statesController.followings?[index]
                                    .followablePage?.pageableType,
                        isFollowed: true,
                        onPressed: () {},
                        onFollowTap: () {},
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      );
    });
  }
}
