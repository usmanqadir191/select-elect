import 'package:flutter/material.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/user_global.dart';

class PostStatisticsHistoryModel {
  int? likesCount;
  int? sharesCount;
  GlobalCommentModel? commentModel;
  GlobalTimelineModel? postModel;
  List<UserGlobal>? likers;
  List<UserGlobal>? shares;
  int? currentId;
  GlobalPaginationModel likersPagination;
  GlobalPaginationModel sharesPagination;
  ScrollController likersScrollController = ScrollController();
  ScrollController sharesScrollController = ScrollController();

  PostStatisticsHistoryModel(
      {this.likesCount = 0,
      this.sharesCount = 0,
      this.commentModel,
      this.postModel,
      this.likers,
      this.shares,
      this.currentId,
      required this.sharesPagination,
      required this.likersPagination,
      required this.likersScrollController,
      required this.sharesScrollController});
}
