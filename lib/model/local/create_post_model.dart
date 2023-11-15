import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/local/local_post_media.dart';

class CreatePostModel {
  int? id;
  String? postText;
  PostPrivacyEnum? postPrivacy;
  PageTypeEnums? type;
  int? typeId;
  PageTypeEnums? pageType;
  List<int>? deletedMedia;
  TimelineTypeEnums? timelineTypeEnum;
  List<LocalPostMediaModel>? postMedia;
  List<Medias>? previousMedia;

  CreatePostModel(
      {this.id,
      this.postText,
      this.postPrivacy = PostPrivacyEnum.public,
      this.type = PageTypeEnums.Page,
      this.typeId,
      this.pageType,
      this.deletedMedia,
      this.timelineTypeEnum,
      this.postMedia,
      this.previousMedia});
}
