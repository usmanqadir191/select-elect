import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PositionComment extends StatelessWidget {
  final String comment;
  final bool? isGeneral;
  final bool? isExpanded;
  final Function()? seeLessMoreOnTap;
  final Function() editOnTap, removeOnTap;

  const PositionComment(
      {super.key,
      required this.comment,
      required this.editOnTap,
      required this.removeOnTap,
      this.isGeneral = true,
      this.seeLessMoreOnTap,
      this.isExpanded});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GeneralExpandableText(
            onTap: seeLessMoreOnTap,
            max: comment.length > 150 ? 0.4 : 1,
            lessOnTap: seeLessMoreOnTap,
            isExpanded: isExpanded,
            text: comment,
            lineHeight: 1.5,
          ),
          WidgetSpacer(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (!isGeneral!)
                Row(
                  children: [
                    TextButtonWidget(
                      onTap: removeOnTap,
                      label: AppTexts.remove,
                      color: AppColors.statesError500,
                    ),
                    WidgetSpacer(
                      width: 16.w,
                    ),
                  ],
                ),
              TextButtonWidget(
                onTap: editOnTap,
                label: AppTexts.edit,
                color: AppColors.primary,
              )
            ],
          ),
          WidgetSpacer(height: 16.h),
        ],
      ),
    );
  }
}
