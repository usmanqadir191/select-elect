import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/endorsement_tile.dart';

class UserProfileStateEndorsed extends StatelessWidget {
  const UserProfileStateEndorsed({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 12.h,
                ),
                Text(
                  "56 Endorsements",
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
                WidgetSpacer(
                  height: 12.h,
                ),
                ListView.builder(
                  itemCount: 7,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Container(
                        margin: EdgeInsets.symmetric(vertical: 12.h),
                        child: const EndorsementTile());
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
