import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

class SearchPeople extends StatelessWidget {
  final bool? isGeneral;

  const SearchPeople({super.key, this.isGeneral});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(
        builder: (discoverSearchController) {
      return Padding(
        padding: EdgeInsets.only(bottom: 46.h, left: 16.w, right: 16.w),
        child: discoverSearchController.discoverSearchModel?.suggestedUsers ==
                null
            ? const ListViewShimmer(
                totalItems: 6,
              )
            : (discoverSearchController
                        .discoverSearchModel?.suggestedUsers?.isEmpty ??
                    true)
                ? const Align(
                    alignment: Alignment.center,
                    child: NoPoliticianExist(
                      title: "No Data Found",
                      subTitle: "No users found against your search",
                    ))
                : ListView.builder(
                    itemCount: discoverSearchController
                            .discoverSearchModel?.suggestedUsers?.length ??
                        0,
                    shrinkWrap: true,
                    physics: const ScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 12.h),
                        child: CommonDiscoverCard(
                          isPolitician: false,
                          name:
                              "${discoverSearchController.discoverSearchModel?.suggestedUsers?[index].firstName} ${discoverSearchController.discoverSearchModel?.suggestedUsers?[index].lastName}",
                          followers: discoverSearchController
                                  .discoverSearchModel!
                                  .suggestedUsers![index]
                                  .followersCount
                                  ?.toString() ??
                              "0",
                          imageUrl:
                              "${discoverSearchController.discoverSearchModel?.suggestedUsers?[index].profileImage}",
                          errorImage: getFirstLetterOfNames(
                                  (discoverSearchController.discoverSearchModel
                                          ?.suggestedUsers?[index].firstName ??
                                      ""),
                                  (discoverSearchController.discoverSearchModel
                                          ?.suggestedUsers?[index].lastName ??
                                      "")) ??
                              "",
                          onTap: () {
                            if (discoverSearchController.discoverSearchModel!
                                    .suggestedUsers![index].id !=
                                Get.find<UserController>().userModel.value.id) {
                              Get.put(ProfileViewController());
                              Get.find<ProfileViewController>()
                                  .goToUserDetailsScreen(
                                discoverSearchController.discoverSearchModel!
                                    .suggestedUsers![index],
                                isPublicView: true,
                              );
                            } else {
                              Get.put(ProfileViewController());
                              Get.find<ProfileViewController>()
                                  .goToUserDetailsScreen(
                                discoverSearchController.discoverSearchModel!
                                    .suggestedUsers![index],
                                isPublicView: false,
                              );
                            }
                          },
                          isFollowed: discoverSearchController
                                      .discoverSearchModel!
                                      .suggestedUsers![index]
                                      .isFollowed ==
                                  true
                              ? 1
                              : 0,
                          followOnTap: discoverSearchController
                                      .discoverSearchModel!
                                      .suggestedUsers![index]
                                      .id !=
                                  Get.find<UserController>().userModel.value.id
                              ? () {
                                  discoverSearchController.followUnFollowOnTap(
                                      discoverSearchController
                                                  .discoverSearchModel!
                                                  .suggestedUsers![index]
                                                  .isFollowed ==
                                              true
                                          ? 1
                                          : 0,
                                      discoverSearchController
                                          .discoverSearchModel!
                                          .suggestedUsers![index]
                                          .id!,
                                      Get.find<UserController>()
                                          .userModel
                                          .value
                                          .id!,
                                      pageType: PageTypeEnums.User.name,
                                      isGeneralSearch: isGeneral);
                                }
                              : null,
                        ),
                      );
                    },
                  ),
      );
    });
  }
}
