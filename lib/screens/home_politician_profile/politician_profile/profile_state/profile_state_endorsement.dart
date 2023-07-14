import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/endorsement_tile.dart';

class ProfileStateEndorsement extends StatelessWidget {
  const ProfileStateEndorsement({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        WidgetSpacer(
          height: 8.h,
        ),
        Text(
          "56 Endorsements",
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
                margin: EdgeInsets.only(bottom: 24.h), child: EndorsementTile());
          },
        ),
      ],
    );
  }
}
