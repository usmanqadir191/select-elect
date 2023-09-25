import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/not_logged_in/not_logged_in_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';

import '../../../configs/routes.dart';

class HomeNewsFeed extends StatelessWidget {
  const HomeNewsFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      if (Get.find<UserController>().isGuest.isFalse) {
        return Column(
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
              color: AppColors.generalBG1,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      color: AppColors.background,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 12.h),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            UserAvatar(
                              radius: 20.h,
                            ),
                            WidgetSpacer(
                              width: 12.w,
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Get.toNamed(routeCreatePost);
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
                    ListView.builder(
                        itemCount: 10,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 4.h),
                            child: NewsFeedWidget(
                              fromProfile: false,
                              title: index % 2 == 0 ? "Joseph R. Biden" : null,
                            ),
                          );
                        }),
                  ],
                ),
              ),
            ))
          ],
        );
      } else {
        return const NotLoggedIn();
      }
    });
  }
}
