import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/not_logged_in/not_logged_in_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/screens/home/component/home_warning_msg.dart';
import 'package:select_elect/utils/util.dart';

class HomeNewsFeed extends StatelessWidget {
  const HomeNewsFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Column(
        children: [
          HomeWarningMSG(
            showSecondaryText: false,
            closeOnTap: () {
              homeController.closeMsg(true);
            },
          ),
          WidgetSpacer(
            height: 12.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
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
                  child: CommonTextFieldNewWithLabel(
                    showLabel: false,
                    borderRadius: 80.r,
                    hintText: AppTexts.whatIsOnYourMind,
                    onSaved: (value) {
                      ///TODO of search on saved
                    },
                    onFieldSubmit: (value) {
                      Util.createPostCampaignOrPageBottomSheet(context);
                    },
                    validator: (value) {
                      ///TODO of search field validator
                    },
                    onTap: () {
                      Util.createPostCampaignOrPageBottomSheet(context);
                    },
                    outerLabelText: '',
                  ),
                )
              ],
            ),
          ),
          WidgetSpacer(
            height: 12.h,
          ),
          Expanded(
              child: Container(
            color: AppColors.generalBG1,
            child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 4.h),
                    child: const NewsFeedWidget(),
                  );
                }),
          ))
        ],
      );
    });

    const NotLoggedIn();
  }
}
