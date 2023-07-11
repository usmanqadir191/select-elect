import 'package:image_picker/image_picker.dart';

class CreatePostModel {
  String? postText;
  bool? isPublic;
  List<XFile>? postMedia;

  CreatePostModel({this.postText, this.isPublic = true, this.postMedia});
}
