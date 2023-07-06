import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';
import 'package:select_elect/utils/extra_function.dart';

class PostInfoScreen extends StatelessWidget {
  const PostInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
          title: AppTexts.postInfo,
          titleSpacing: 16.w,
          centerTitle: false,
        ),
        body: DefaultTabController(
          length: 2,
          child: Column(
            children: [
              TabBar(
                indicatorWeight: 1,
                isScrollable: false,
                indicatorColor: AppColors.secondary500,
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.generalSecondary,
                labelPadding: EdgeInsets.symmetric(horizontal: 9.w),
                labelStyle: AppTextStyle.bodySmallMedium
                    .copyWith(color: AppColors.primary, fontSize: 14.sp),
                unselectedLabelStyle: AppTextStyle.bodyNormalRegular.copyWith(
                    color: AppColors.generalSecondary, fontSize: 14.sp),
                tabs: postInfoTabs,
              ),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  padding: EdgeInsets.only(top: 16.h),
                  child: const TabBarView(
                    children: [LikedListing(), PostSharersListing()],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

///post liker/'s listing widget
///
class LikedListing extends StatelessWidget {
  const LikedListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.0.w,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "24343434 ${AppTexts.likes}",
                style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
              ),
            ],
          ),
          WidgetSpacer(
            height: 8.h,
          ),
          Expanded(
            child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0.h),
                    child: UsersListItemWidget(
                      title: "Cory Skinner",
                      isFollowed: index % 2 == 0 ? false : true,
                      onPressed: () {},
                      onFollowTap: () {},
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}

///post sharers listing widget
///
class PostSharersListing extends StatelessWidget {
  const PostSharersListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.0.w,
      ),
      child: Column(
        children: [
          WidgetSpacer(
            height: 16.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "24343434 ${AppTexts.shares}",
                style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
              ),
            ],
          ),
          WidgetSpacer(
            height: 12.h,
          ),
          Expanded(
            child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: UsersListItemWidget(
                      title: "Cory Skinner",
                      isFollowed: (index % 2) == 0 ? false : true,
                      onPressed: () {},
                      onFollowTap: () {},
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}
