import 'dart:developer';
import 'dart:io';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/create_post_model.dart';
import 'package:select_elect/repositories/common_repository.dart';

class HomeRepository extends ApiHelper {
  ///API function to get ballot details
  ///
  Future<GeneralResponseModel?> findYourBallotGetRepo(String address, String year) async {
    try {
      dynamic resultData = await super.get(
          "findYourBallot",
          super
              .getApiUrls()[findYourBallot]!
              .replace(queryParameters: ApiHelper().getFindYourBallotParams(address, year)),
          super.defaultHeader);
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("find your ballot listing exception => ${e.toString()}");
      return null;
    }
  }

  ///API function to get ballot details
  ///
  Future<GeneralResponseModel?> compareRepoFunction(List<int> ids) async {
    try {
      dynamic resultData = await super.post(
          "comparePoliticians",
          super.getApiUrls()[compareCandidates]!,
          super.getAuthHeader(),
          <String, dynamic>{"ids": ids});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get compare results repo exception => ${e.toString()}");
      return null;
    }
  }

  ///API function to create a post
  ///
  Future<GeneralResponseModel?> createPostRequest(CreatePostModel createPostModel) async {
    try {
      final fields = <String, String>{
        "status": createPostModel.postPrivacy?.name ?? "",
        "user_id": createPostModel.typeId.toString(),
      };
      if (createPostModel.globalIssueModel != null) {
        fields.addAll({"issue_id": createPostModel.globalIssueModel!.page!.user!.id!.toString()});
      }

      if (createPostModel.isPoll == false) {
        fields.addAll({
          "description": createPostModel.postText ?? "",
        });
      } else {
        fields.addAll({
          "poll[question]": createPostModel.pollQuestion ?? "",
          "poll[expiration_date]": createPostModel.pollExpirationDate ?? "",
          "poll[expiration_time]": createPostModel.pollExpirationTime ?? "",
        });
        for (int i = 0; i < (createPostModel.pollAnswers?.length ?? 0); i++) {
          fields.addAll({"poll[answers][$i]": createPostModel.pollAnswers![i]});
        }
      }

      List<File> files = [];
      if (createPostModel.isPoll == false) {
        for (int i = 0; i < (createPostModel.postMedia?.length ?? 0); i++) {
          fields.addAll({"media[$i][media_type]": createPostModel.postMedia![i].mediaType!.name});
          files.add(createPostModel.postMedia![i].mediaFile!);
        }
      }

      log("fields-->${fields.toString()}");
      var data = await CommonRepository().createPostMultiPartRequest(
          super.getApiUrls()[createPost]!, super.getAuthHeader(), files, fields);
      log("post data-->${data.toString()}");
      return GeneralResponseModel.fromJson(data);
    } catch (e) {
      log("exception in create post request => ${e.toString()}");
      return null;
    }
  }

  ///API function to create a post
  ///
  Future<GeneralResponseModel?> sharePostRepoFunction(CreatePostModel createPostModel) async {
    try {
      final fields = <String, dynamic>{
        "status": createPostModel.postPrivacy?.name ?? "",
        "user_id": createPostModel.typeId.toString(),
        "description": createPostModel.postText ?? "",
        "parent_post_id": createPostModel.parentPost!.id,
      };
      if (createPostModel.globalIssueModel != null) {
        fields.addAll({"issue_id": createPostModel.globalIssueModel!.page!.user!.id!.toString()});
      }
      dynamic resultData = await super
          .post("sharePost", super.getApiUrls()[sharePost]!, super.getAuthHeader(), fields);
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("exception in share post request => ${e.toString()}");
      return null;
    }
  }

  ///API function to update a post
  ///
  Future<GeneralResponseModel?> updatePostRepoFunction(CreatePostModel createPostModel) async {
    try {
      final fields = <String, String>{
        "status": createPostModel.postPrivacy?.name ?? "",
        "description": createPostModel.postText ?? "",
        "userable_type": createPostModel.type?.name ?? "",
        "user_id": createPostModel.typeId.toString(),
        "_method": "Put",
      };
      if (createPostModel.globalIssueModel != null) {
        fields.addAll({"issue_id": createPostModel.globalIssueModel!.page!.user!.id!.toString()});
      }
      List<File> files = [];
      for (int i = 0; i < (createPostModel.postMedia?.length ?? 0); i++) {
        fields.addAll({"media[$i][media_type]": createPostModel.postMedia![i].mediaType!.name});
        files.add(createPostModel.postMedia![i].mediaFile!);
      }
      var data = await CommonRepository().createPostMultiPartRequest(
          Uri.parse("${super.getApiUrls()[updatePost]!}${createPostModel.id}"),
          super.getAuthHeader(),
          files,
          fields);
      log("update post response => $data");
      return GeneralResponseModel.fromJson(data);
    } catch (e) {
      log("exception in update post repo function => ${e.toString()}");
      return null;
    }
  }

  ///API function to get news feed listing
  ///
  Future<GeneralResponseModel?> getNewsFeedListing(
      {int? userId, int? page = 1, int? perPage = 15}) async {
    try {
      dynamic resultData = await super.get(
          "postsListing",
          super.getApiUrls()[postListing]!.replace(
              queryParameters:
                  super.getNewsFeedParams(userId, page: page, perPage: perPage, isGeneral: true)),
          super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in get newsfeed repo => ${e.toString()}");
      return null;
    }
  }

  ///get Comments listing on a post
  ///
  Future<GeneralResponseModel?>? getPostDetailsRepo(int postId) async {
    try {
      dynamic resultData = await super.get("getPostDetails",
          Uri.parse("${super.getApiUrls()[getPostDetail]!}$postId"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in getting post details repo => ${e.toString()}");
      return null;
    }
  }
}
