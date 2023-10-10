import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/local_post_media.dart';

class CreatePostModel {
  String? postText;
  PostPrivacyEnum? postPrivacy;
  List<LocalPostMediaModel>? postMedia;

  CreatePostModel(
      {this.postText,
      this.postPrivacy = PostPrivacyEnum.public,
      this.postMedia});
}
