import 'dart:io';

class CommentModel {
  String? id;
  int? postId;
  int? userId;
  int? parentId;
  File? commentImage;
  bool? isReply;
  bool? isLongPress;
  String? replyingTo;
  String? text;
  String? previousRoute;

  CommentModel(
      {this.id,
      this.postId,
      this.userId,
      this.parentId,
      this.commentImage,
      this.isReply,
      this.isLongPress,
      this.replyingTo,
      this.text,
      this.previousRoute});
}
