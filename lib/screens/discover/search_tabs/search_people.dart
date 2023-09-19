import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/utils/extra_function.dart';

class SearchPeople extends StatelessWidget {
  const SearchPeople({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(
        builder: (discoverSearchController) {
      return Padding(
        padding: EdgeInsets.only(bottom: 46.h, left: 16.w, right: 16.w),
        child: ListView.builder(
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
                followers: '0',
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
                  discoverSearchController.goToUserDetailsScreen(
                      discoverSearchController
                          .discoverSearchModel!.suggestedUsers![index]);
                },
              ),
            );
          },
        ),
      );
    });
  }
}
