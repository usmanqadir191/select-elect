import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:get/get.dart";
import "package:intl/intl.dart";
import "package:select_elect/controller/common_api_controller.dart";
import "package:select_elect/controller/home_controller.dart";
import "package:select_elect/controller/user_controller.dart";
import "package:select_elect/helpers/app_text_style.dart";
import "package:select_elect/model/global/timeline_models/global_timeline_model.dart";

import "package:select_elect/screens/home/polls/sampl_poll.dart";
import "package:select_elect/utils/extra_function.dart";

// class PollWidget extends StatelessWidget {
//   final GlobalTimelineModel globalTimelineModel;
//
//   const PollWidget({super.key, required this.globalTimelineModel});
//
//   @override
//   Widget build(BuildContext context) {
//     return FlutterPolls(
//       pollId: pollData['id'].toString(),
//       onVoted: (PollOption pollOption, int newTotalVotes) async {
//         Get.find<CommonApiController>().voteOnPoll(
//             Get.find<UserController>().userModel.value.id!,
//             globalTimelineModel.pollModel!.id!,
//             int.parse(pollOption.id.toString()));
//         return true;
//       },
//       pollOptionsBorderRadius: BorderRadius.circular(8.r),
//       pollOptionsHeight: 48.h,
//       pollTitle: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           Expanded(
//             child: Text(
//               globalTimelineModel.pollModel?.question ?? "",
//               style: AppTextStyle.bodyNormalRegular,
//               textAlign: TextAlign.start,
//             ),
//           ),
//         ],
//       ),
//       heightBetweenTitleAndOptions: 8.h,
//       pollOptions: List<PollOption>.from(
//         globalTimelineModel.pollModel!.poleAnswers!.map(
//           (option) {
//             var a = PollOption(
//               id: option.id.toString(),
//               title: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Padding(
//                   padding: EdgeInsets.only(left: 16.w),
//                   child: Text(
//                     option.answer!,
//                     style: AppTextStyle.bodyNormalRegular,
//                     textAlign: TextAlign.end,
//                   ),
//                 ),
//               ),
//               votes: option.votesCount ?? 0,
//             );
//             return a;
//           },
//         ),
//       ),
//       votedPercentageTextStyle: const TextStyle(
//         fontSize: 14,
//         fontWeight: FontWeight.w600,
//       ),
//       votedBackgroundColor: AppColors.white,
//       votedPollOptionsBorder: Border.all(color: AppColors.generalTertiary),
//       votedProgressColor: AppColors.generalBG1,
//       votedCheckmark: const Icon(
//         Icons.add,
//         color: Colors.transparent,
//       ),
//       leadingVotedProgessColor: AppColors.primary100,
//       voteInProgressColor: AppColors.generalBG1,
//       votedPollOptionsRadius: Radius.circular(8.r),
//       pollOptionsBorder: Border.all(color: AppColors.generalTertiary),
//       metaWidget: Row(
//         children: [
//           WidgetSpacer(
//             width: 2.w,
//           ),
//           Text(
//             '·',
//             style: AppTextStyle.captionRegular,
//           ),
//           WidgetSpacer(
//             width: 2.w,
//           ),
//           Text(
//             "Expires ${DateFormat("MMM d, y").format(DateTime.parse(globalTimelineModel.expirationDate ?? ""))} at ${DateFormat("h:mm a").format(DateTime.parse("1970-01-01 ${globalTimelineModel.expirationTime}"))}",
//             style: AppTextStyle.captionRegular,
//           ),
//         ],
//       ),
//       votesText: "votes",
//       votesTextStyle: AppTextStyle.captionRegular,
//     );
//   }
// }

class PollWidget extends StatelessWidget {
  final GlobalTimelineModel globalTimelineModel;
  const PollWidget({super.key, required this.globalTimelineModel});

  @override
  Widget build(BuildContext context) {
    return PollSample(
      pollId: pollData['id'].toString(),
      title: globalTimelineModel.pollModel?.question ?? "",
      hasVoted: Get.find<HomeController>()
                  .findVotedAnswerId(globalTimelineModel.pollModel!.poleAnswers!) !=
              0
          ? true
          : false,
      userVotedOptionId: Get.find<HomeController>()
          .findVotedAnswerId(globalTimelineModel.pollModel!.poleAnswers!)
          .toString(),
      expiryDate:
          "${DateFormat("MMM d, y").format(DateTime.parse(globalTimelineModel.expirationDate ?? ""))} at ${DateFormat("h:mm a").format(DateTime.parse("1970-01-01 ${globalTimelineModel.expirationTime}"))}",
      pollOptions: List<PollOption>.from(
        globalTimelineModel.pollModel!.poleAnswers!.map(
          (option) {
            var a = PollOption(
              id: option.id.toString(),
              title: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 16.w),
                  child: Text(
                    option.answer!,
                    style: AppTextStyle.bodyNormalRegular,
                    textAlign: TextAlign.end,
                  ),
                ),
              ),
              votes: option.votesCount ?? 0,
            );
            return a;
          },
        ),
      ),
      onVoted: (PollOption pollOption, int newTotalVotes) async {
        Get.find<CommonApiController>().voteOnPoll(
            Get.find<UserController>().userModel.value.id!,
            globalTimelineModel.pollModel!.id!,
            int.parse(pollOption.id.toString()));
        return true;
      },
    );
  }
}
