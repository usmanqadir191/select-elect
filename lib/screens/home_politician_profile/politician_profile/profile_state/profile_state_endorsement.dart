import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/endorsement_tile.dart';

class ProfileStateEndorsement extends StatelessWidget {
  final bool? isPrivateView;
  final String? title;

  const ProfileStateEndorsement(
      {super.key, this.isPrivateView = false, this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (isPrivateView!)
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: Text(
                  "100 ${title ?? AppTexts.endorsements}",
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ),
            ],
          ),
        WidgetSpacer(
          height: 16.h,
        ),
        Expanded(
          child: ListView.builder(
            itemCount: 7,
            shrinkWrap: false,
            itemBuilder: (context, index) {
              return Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 16.h),
                  child: const EndorsementTile());
            },
          ),
        ),
      ],
    );
  }
}
