import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';

class PostCaptionWidget extends StatelessWidget {
  final bool? isIssue;
  final GlobalIssueModel? issue;
  final String? description;
  final bool? isExpanded;
  final Function()? readLessOnTap;
  final Function()? readMoreOnTap;

  const PostCaptionWidget(
      {Key? key,
      this.isIssue = false,
      this.issue,
      this.description,
      this.isExpanded = false,
      this.readLessOnTap,
      this.readMoreOnTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isIssue == true && (issue?.title?.isNotEmpty ?? false))
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: issue != null
                    ? () {
                        Get.find<IssuesController>().goToIssueDetailScreen(issue!.id!.toInt());
                      }
                    : null,
                child: Container(
                  margin: EdgeInsets.only(top: 10.h),
                  padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
                  decoration: BoxDecoration(
                    color: AppColors.stateWarning500,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Text(
                    issue?.title ?? "",
                    style: AppTextStyle.captionMedium,
                  ),
                ),
              ),
            ],
          ),
        if (description?.isNotEmpty ?? false)
          Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: GeneralExpandableText(
                    onTap: readMoreOnTap,
                    max: (description?.length ?? 0) > 150 ? 0.4 : 1,
                    lessOnTap: readLessOnTap,
                    isExpanded: isExpanded,
                    text: description ?? "",
                    lineHeight: 1.5,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
