class CommentModel {
  String? id;
  bool? isReply;
  bool? isLongPress;
  String? replyingTo;
  String? text;

  CommentModel(
      {this.id, this.isReply, this.isLongPress, this.replyingTo, this.text});
}
