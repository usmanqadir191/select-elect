import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/endorsement_tile.dart';
import 'package:select_elect/screens/home_politician_profile/component/follower_tile.dart';

class ProfileStateEndorsement extends StatelessWidget {
  const ProfileStateEndorsement({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
            itemBuilder: (context, index) {
              return Container(
                  margin: EdgeInsets.only(bottom: 12.h), child: EndorsementTile());
            },
          ),
        ],
      ),
    );
  }
}
