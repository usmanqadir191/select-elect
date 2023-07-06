import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/follower_tile.dart';

class ProfileStateVolunteer extends StatelessWidget {
  const ProfileStateVolunteer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            "1245 Volunteer",
            style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
          ),
        ),
        WidgetSpacer(
          height: 12.h,
        ),
        ListView.builder(
          itemCount: 7,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return FollowerTile();
          },
        ),
      ],
    );
  }
}
