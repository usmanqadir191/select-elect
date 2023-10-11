import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PostCaptionWidget extends StatelessWidget {
  final bool? isIssue;
  final String? issueText;

  const PostCaptionWidget({Key? key, this.isIssue = false, this.issueText})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isIssue == true)
          WidgetSpacer(
            height: 4.h,
          ),
        if (isIssue == true)
          Container(
            padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
            decoration: BoxDecoration(
              color: AppColors.stateWarning500,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: Text(
              issueText ?? "",
              style: AppTextStyle.captionMedium,
            ),
          ),
        if (isIssue == true)
          WidgetSpacer(
            height: 8.h,
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              issueText!,
              style: AppTextStyle.bodyNormalRegular,
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ],
    );
  }
}
