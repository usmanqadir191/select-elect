import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/timeline_models/poll_answer_model.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PollSample extends HookWidget {
  String title;
  String pollId;
  bool? pollEnded;
  bool? hasVoted;
  final List<PoleAnswers> answers;
  String expiryDate;
  String? userVotedOptionId;
  List<PollOption> pollOptions;
  final Future<bool> Function(PollOption pollOption, int newTotalVotes) onVoted;

  PollSample({
    super.key,
    required this.title,
    this.pollEnded,
    required this.pollId,
    required this.expiryDate,
    this.hasVoted = false,
    this.userVotedOptionId = "1",
    required this.pollOptions,
    required this.answers,
    required this.onVoted,
  });

  @override
  Widget build(BuildContext context) {
    log(userVotedOptionId ?? "");
    final hasPollEnded = useState(pollEnded);
    final userHasVoted = useState(hasVoted);
    final votedOption = useState<PollOption?>(
      hasVoted == false
          ? null
          : pollOptions.firstWhereOrNull(
              (pollOption) => pollOption.id == userVotedOptionId,
            ),
    );
    // final votedOption = useState<PollOption?>(hasVoted == false
    //     ? null
    //     : pollOptions
    //         .where(
    //           (pollOption) => pollOption.id == userVotedOptionId,
    //         )
    //         .toList()
    //         .first);

    final totalVotes = useState<int>(pollOptions.fold(
      0,
      (acc, option) => acc + option.votes,
    ));

    totalVotes.value = totalVotes.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      key: ValueKey(pollId),
      children: [
        Text(
          title,
          style: AppTextStyle.bodyNormalRegular,
        ),
        WidgetSpacer(
          height: 10.h,
        ),
        if (pollOptions.isEmpty)
          throw ("Poll option should not empty")
        else
          ...pollOptions.map((pollOption) {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Material(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7.r),
                ),
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(7.r),
                  onTap: () async {
                    votedOption.value = pollOption;

                    bool success = await onVoted(
                      votedOption.value!,
                      totalVotes.value,
                    );

                    if (success) {
                      if (Get.find<HomeController>()
                              .findVotedAnswerId(answers) ==
                          pollOption.id) {
                        log("voted option");
                      }
                      pollOption.votes++;
                      totalVotes.value++;
                      userHasVoted.value = true;
                      //hasVoted = true;
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(
                      bottom: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.generalTertiary),
                      borderRadius: BorderRadius.all(
                        Radius.circular(7.r),
                      ),
                    ),
                    child: LinearPercentIndicator(
                      //  width: 350.w,
                      padding: EdgeInsets.zero,
                      lineHeight: 48.h,
                      percent: userHasVoted.value == true
                          ? totalVotes.value == 0
                              ? 0
                              : pollOption.votes / totalVotes.value
                          : 0.0,
                      animation: true,
                      backgroundColor: Colors.white,
                      progressColor: votedOption.value?.id == pollOption.id
                          ? AppColors.primary100
                          : AppColors.generalBG1,
                      barRadius: Radius.circular(7.r),

                      center: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              child: pollOption.title,
                            ),
                            if (userHasVoted.value == true)
                              Text(
                                totalVotes.value == 0
                                    ? "0 Votes"
                                    : '${(pollOption.votes / totalVotes.value * 100).toStringAsFixed(0)}%',
                                style: AppTextStyle.bodyNormalRegular,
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
            Text(
              '${totalVotes.value} Votes',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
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
                    "Expires $expiryDate",
                    style: AppTextStyle.captionRegular,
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
