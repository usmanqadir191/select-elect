import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/local_post_media.dart';

class CreatePostModel {
  int? id;
  String? postText;
  PostPrivacyEnum? postPrivacy;
  PageTypeEnums? type;
  int? typeId;
  PageTypeEnums? pageType;
  List<LocalPostMediaModel>? postMedia;

  CreatePostModel(
      {this.id,
      this.postText,
      this.postPrivacy = PostPrivacyEnum.public,
      this.type = PageTypeEnums.Page,
      this.typeId,
      this.pageType,
      this.postMedia});
}
