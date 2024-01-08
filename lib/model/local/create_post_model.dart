import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/local/local_post_media.dart';

class CreatePostModel {
  int? id;
  String? postText;
  PostPrivacyEnum? postPrivacy;
  PageTypeEnums? type;
  int? typeId;
  bool? isPoll;
  PageTypeEnums? pageType;
  List<int>? deletedMedia;
  TimelineTypeEnums? timelineTypeEnum;
  List<LocalPostMediaModel>? postMedia;
  List<Medias>? previousMedia;
  String? pollQuestion;
  GlobalIssueModel? globalIssueModel;
  String? pollExpirationDate;
  String? pollExpirationTime;
  List<String>? pollAnswers;
  GlobalTimelineModel? parentPost;
  TimelineTypeEnums? parentPostTimeline;
  Page? postAs;
  bool? showCreatedBy;

  CreatePostModel(
      {this.id,
      this.postText,
      this.postPrivacy = PostPrivacyEnum.public,
      this.type = PageTypeEnums.Page,
      this.typeId,
      this.isPoll,
      this.pageType,
      this.deletedMedia,
      this.timelineTypeEnum,
      this.postMedia,
      this.previousMedia,
      this.pollQuestion,
      this.globalIssueModel,
      this.pollAnswers,
      this.pollExpirationDate,
      this.pollExpirationTime,
      this.showCreatedBy,
      this.parentPost,
      this.postAs,
      this.parentPostTimeline});
}
