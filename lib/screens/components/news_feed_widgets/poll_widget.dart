import "package:flutter/material.dart";
import "package:select_elect/helpers/app_text_style.dart";
import "package:select_elect/model/global/timeline_models/global_timeline_model.dart";
import "package:select_elect/screens/home/polls/sampl_poll.dart";

class PollWidget extends StatelessWidget {
  final GlobalTimelineModel globalTimelineModel;
  final Function(PollOption)? onVote;

  const PollWidget({super.key, required this.globalTimelineModel, required this.onVote});

  @override
  Widget build(BuildContext context) {
    return PollChildWidget(
      globalTimelineModel: globalTimelineModel,
      pollOptions: List<PollOption>.from(
        globalTimelineModel.pollModel!.poleAnswers!.map(
          (option) {
            var a = PollOption(
              id: option.id.toString(),
              title: Text(
                option.answer!,
                style: AppTextStyle.bodyNormalRegular.copyWith(overflow: TextOverflow.ellipsis),
                maxLines: 2,
                textAlign: TextAlign.start,
                overflow: TextOverflow.ellipsis,
              ),
              votes: option.votesCount ?? 0,
            );
            return a;
          },
        ),
      ),
      onVote: onVote,
    );
  }
}
