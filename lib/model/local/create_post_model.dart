class CreatePostModel {
  String? postText;
  bool? isPublic;
  List<String>? postMedia;

  CreatePostModel({this.postText, this.isPublic = true, this.postMedia});
}
