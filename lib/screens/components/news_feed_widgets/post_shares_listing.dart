import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';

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
      child: SingleChildScrollView(
        child: Column(
          children: [
            WidgetSpacer(
              height: 12.h,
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
            ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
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
          ],
        ),
      ),
    );
  }
}
