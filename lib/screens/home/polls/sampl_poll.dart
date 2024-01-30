import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/screens/components/custom_radio_button/custom_radio_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class PollChildWidget extends StatefulWidget {
  final List<PollOption> pollOptions;
  final GlobalTimelineModel? globalTimelineModel;
  final Function(PollOption)? onVote;

  const PollChildWidget({
    super.key,
    this.globalTimelineModel,
    required this.pollOptions,
    this.onVote,
  });

  @override
  State<PollChildWidget> createState() => _PollChildWidgetState();
}

class _PollChildWidgetState extends State<PollChildWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      key: ValueKey(widget.globalTimelineModel!.id!),
      children: [
        if (isExpired(widget.globalTimelineModel!.expirationDate!,
            widget.globalTimelineModel!.expirationTime!))
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.statesError100,
                  borderRadius: BorderRadius.circular(kBorderRadius8)),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppAssets.infoRed,
                  ),
                  WidgetSpacer(
                    width: 12.w,
                  ),
                  Text(
                    AppTexts.thisPollHasEnded,
                    style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalPrimary),
                  ),
                ],
              ),
            ),
          ),
        Text(
          widget.globalTimelineModel!.pollModel!.question!,
          style: AppTextStyle.bodyNormalRegular,
        ),
        WidgetSpacer(
          height: 10.h,
        ),
        if (widget.pollOptions.isEmpty)
          throw ("Poll option should not empty")
        else
          ...widget.pollOptions.map((pollOption) {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Material(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7.r),
                ),
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(7.r),
                  onTap: widget.onVote != null
                      ? () {
                          if (isExpired(widget.globalTimelineModel!.expirationDate!,
                                  widget.globalTimelineModel!.expirationTime!) ==
                              false) {
                            widget.onVote!(pollOption);
                          } else {
                            setState(() {});
                          }
                        }
                      : null,
                  child: Container(
                    margin: const EdgeInsets.only(
                      bottom: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: widget.globalTimelineModel!.pollModel!.poleAnswers!
                                      .where((element) => element.isVoted == 1)
                                      .isNotEmpty &&
                                  widget.globalTimelineModel!.pollModel!.poleAnswers!
                                          .where((element) => element.isVoted == 1)
                                          .first
                                          .id
                                          .toString() ==
                                      pollOption.id
                              ? AppColors.primary
                              : AppColors.generalTertiary),
                      borderRadius: BorderRadius.all(
                        Radius.circular(7.r),
                      ),
                    ),
                    child: LinearPercentIndicator(
                      //  width: 350.w,
                      padding: EdgeInsets.zero,
                      lineHeight: 48.h,
                      percent: (widget.globalTimelineModel!.pollModel!.poleAnswers!
                                      .where((element) => element.isVoted == 1)
                                      .isNotEmpty ||
                                  isExpired(widget.globalTimelineModel!.expirationDate!,
                                      widget.globalTimelineModel!.expirationTime!)) &&
                              ((widget.globalTimelineModel?.votesCount ?? 0) > 0)
                          ? pollOption.votes / (widget.globalTimelineModel?.votesCount ?? 0)
                          : 0.0,
                      animation: true,
                      backgroundColor: Colors.white,
                      progressColor: widget.globalTimelineModel!.pollModel!.poleAnswers!
                                  .where((element) => element.isVoted == 1)
                                  .isNotEmpty &&
                              widget.globalTimelineModel!.pollModel!.poleAnswers!
                                      .where((element) => element.isVoted == 1)
                                      .first
                                      .id
                                      .toString() ==
                                  pollOption.id
                          ? AppColors.primary100
                          : isExpired(widget.globalTimelineModel!.expirationDate!,
                                      widget.globalTimelineModel!.expirationTime!) &&
                                  pollOption.votes > 0
                              ? AppColors.generalBG1
                              : AppColors.generalBG1,
                      barRadius: Radius.circular(7.r),
                      center: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 9,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  if (isExpired(widget.globalTimelineModel!.expirationDate!,
                                          widget.globalTimelineModel!.expirationTime!) ==
                                      false)
                                    CustomRadioButton(
                                      isActive: widget.globalTimelineModel!.pollModel!.poleAnswers!
                                              .where((element) => element.isVoted == 1)
                                              .isNotEmpty &&
                                          widget.globalTimelineModel!.pollModel!.poleAnswers!
                                                  .where((element) => element.isVoted == 1)
                                                  .first
                                                  .id
                                                  .toString() ==
                                              pollOption.id,
                                      isWhite: true,
                                    ),
                                  if (isExpired(widget.globalTimelineModel!.expirationDate!,
                                          widget.globalTimelineModel!.expirationTime!) ==
                                      false)
                                    WidgetSpacer(
                                      width: 12.w,
                                    ),
                                  Expanded(
                                    flex: 8,
                                    child: Padding(
                                      padding: EdgeInsets.only(bottom: 3.h),
                                      child: pollOption.title!,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (widget.globalTimelineModel!.pollModel!.poleAnswers!
                                    .where((element) => element.isVoted == 1)
                                    .isNotEmpty ||
                                isExpired(widget.globalTimelineModel!.expirationDate!,
                                    widget.globalTimelineModel!.expirationTime!))
                              Expanded(
                                flex: 2,
                                child: Text(
                                  pollOption.votes == 0
                                      ? "0%"
                                      : '${(pollOption.votes / (widget.globalTimelineModel?.votesCount ?? 0) * 100).toStringAsFixed(0)}%',
                                  style: AppTextStyle.bodyNormalRegular,
                                  textAlign: TextAlign.end,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        Row(
          children: [
            Text('${widget.globalTimelineModel!.votesCount ?? 0} ${AppTexts.votes}',
                style: AppTextStyle.captionRegular
                    .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary)),
            if (isExpired(widget.globalTimelineModel!.expirationDate!,
                    widget.globalTimelineModel!.expirationTime!) ==
                false)
              Expanded(
                child: Row(
                  children: [
                    WidgetSpacer(
                      width: 2.w,
                    ),
                    Text(
                      '·',
                      style: AppTextStyle.captionRegular,
                    ),
                    WidgetSpacer(
                      width: 2.w,
                    ),
                    Text(
                      "Expires ${DateFormat("MMM d, y").format(DateTime.parse(widget.globalTimelineModel!.expirationDate ?? ""))} at ${DateFormat("h:mm a").format(DateTime.parse("1970-01-01 ${widget.globalTimelineModel!.expirationTime}"))}",
                      style: AppTextStyle.captionRegular
                          .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class PollOption {
  PollOption({
    this.id,
    this.title,
    required this.votes,
  });

  final String? id;
  final Widget? title;
  int votes;
}
