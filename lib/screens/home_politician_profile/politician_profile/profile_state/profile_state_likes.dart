import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';

class ProfileStateLikes extends StatelessWidget {
  const ProfileStateLikes({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: ListView(
        children: [
          WidgetSpacer(
            height: 8.h,
          ),
          Text(
            "100 ${AppTexts.likes}",
            style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
          ),
          WidgetSpacer(
            height: 18.h,
          ),
          ListView.builder(
            itemCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(bottom: 22.h),
                child: UsersListItemWidget(
                  title: "Cory Skinner",
                  isFollowed: index % 2 == 0 ? false : true,
                  onPressed: () {},
                  onFollowTap: () {},
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
