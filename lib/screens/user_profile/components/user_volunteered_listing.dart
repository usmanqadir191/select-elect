import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';

class UserProfileStateVolunteered extends StatelessWidget {
  const UserProfileStateVolunteered({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            WidgetSpacer(
              height: 12.h,
            ),
            Text(
              "56 ${AppTexts.volunteered}",
              style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            ListView.builder(
                itemCount: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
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
          ],
        ),
      ),
    );
  }
}
