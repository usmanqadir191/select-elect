import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_politician/verification_model.dart';
import 'package:select_elect/model/local/comment_model.dart';
import 'package:select_elect/model/local/local_member_model.dart';
import 'package:select_elect/model/local/local_report_model.dart';
import 'package:select_elect/model/local/position_on_issue_local.dart';
import 'package:select_elect/model/local/volunteer_model.dart';

import '../utils/util.dart';

class CommonRepository extends ApiHelper {
  ///Documents common api functions

  ///function to upload banner or profile images for any type of page
  Future<GeneralResponseModel?>? uploadProfileOrBannerImagesRepo(
      String userId, File? profileImage, File? bannerImage, String type) async {
    try {
      dynamic resultData = await super.profileBannerImageUpload(
          super.getApiUrls()[uploadProfileOrBannerImage]!,
          super.getAuthHeader(),
          profileImage,
          bannerImage,
          <String, String>{"user_id": userId, "page_type": type});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in upload profile or banner image => ${e.toString()}");
      return null;
    }
  }

  ///function to add update verification documents
  ///for any type of page
  Future<GeneralResponseModel?>? addUpdateVerificationDocumentsRepo(
      VerificationModel verificationModel,
      {bool? isUpdate = false}) async {
    try {
      dynamic resultData = await super.post(
          "uploadVerificationDocuments",
          super.getApiUrls()[uploadVerificationDocument]!,
          super.getAuthHeader(),
          verificationModel.toJson());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in upload verification documents => ${e.toString()}");
      return null;
    }
  }

  ///delete page common api function
  ///

  ///delete page API function
  Future<GeneralResponseModel?>? deletePageRepo(int id, String pageType) async {
    try {
      dynamic resultData = await super.post("delete page api", super.getApiUrls()[deletePage]!,
          super.getAuthHeader(), <String, String>{"id": "$id", "page_type": pageType});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in delete page repo => ${e.toString()}");
      return null;
    }
  }

  ///remove images common api function

  ///function to remove profile, banner image or both
  Future<GeneralResponseModel?>? removePageProfileOrBannerImagesRepo(
      int userId, int profile, int banner, PageTypeEnums type) async {
    try {
      dynamic resultData = await super.post("removeUserImages",
          super.getApiUrls()[removePageImages]!, super.getAuthHeader(), <String, dynamic>{
        "user_id": userId.toString(),
        "is_profile": profile,
        "is_banner": banner,
        "page_type": type.name.replaceAll("_", " ")
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in remove pages profile or banner image => ${e.toString()}");
      return null;
    }
  }

  ///states common api functions like/unlike,follow/unfollow, endorse, volunteer
  ///

  ///function to follow a page, user
  Future<GeneralResponseModel?>? followRepo(int followableId, int followerableId) async {
    try {
      dynamic resultData = await super
          .post("follow", super.getApiUrls()[follow]!, super.getAuthHeader(), <String, dynamic>{
        "follow_id": followableId,
        "follower_id": followerableId,
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in follow api repo => ${e.toString()}");
      return null;
    }
  }

  ///function to unfollow a page, user
  Future<GeneralResponseModel?>? unfollowRepo(int followableId, int followerableId) async {
    try {
      dynamic resultData = await super
          .post("unfollow", super.getApiUrls()[unFollow]!, super.getAuthHeader(), <String, dynamic>{
        "follow_id": followableId,
        "follower_id": followerableId,
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in unfollow api repo => ${e.toString()}");
      return null;
    }
  }

  ///function to like a page, user
  Future<GeneralResponseModel?>? likeRepoFunction(
      String likeableType, int likeableId, int likerId) async {
    try {
      dynamic resultData = await super
          .post("like", super.getApiUrls()[like]!, super.getAuthHeader(), <String, dynamic>{
        "likeable_type": likeableType,
        "likeable_id": likeableId,
        "likerable_type": "User",
        "likerable_id": likerId
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in like api repo => ${e.toString()}");
      return null;
    }
  }

  ///function to like a page, user
  Future<GeneralResponseModel?>? unlikeRepoFunction(
      String likeableType, int likeableId, int likerId) async {
    try {
      dynamic resultData = await super
          .post("unlike", super.getApiUrls()[unlike]!, super.getAuthHeader(), <String, dynamic>{
        "likeable_type": likeableType,
        "likeable_id": likeableId,
        "likerable_type": "User",
        "likerable_id": likerId
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in unlike api repo => ${e.toString()}");
      return null;
    }
  }

  ///get states listing repo function
  ///
  ///function to get states listing according to the
  ///type of state or all states

  Future<GeneralResponseModel?>? getStatesListingRepoFunction(
      Map<String, String> queryParams) async {
    try {
      dynamic resultData = await super.get(
        "getStatesListing",
        queryParams['post_id'] == null
            ? super.getApiUrls()[statesData]!.replace(queryParameters: queryParams)
            : super.getApiUrls()[postSharesListing]!.replace(queryParameters: queryParams),
        super.getAuthHeader(),
      );
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in getting states listing repo => ${e.toString()}");
      return null;
    }
  }

  ///function to get states listing according to the
  ///type of state or all states

  Future<GeneralResponseModel?>? getPostCommentsLikesListing(
      Map<String, String> queryParams) async {
    try {
      dynamic resultData = await super.get(
        "get post comments Likes listing",
        super.getApiUrls()[getPostCommentsLikes]!.replace(queryParameters: queryParams),
        super.getAuthHeader(),
      );
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in getting post or comments likes listing => ${e.toString()}");
      return null;
    }
  }

  ///function to endorse a page
  Future<GeneralResponseModel?>? endorseRepoFunction(
      int endorsedId, int endorsementId, String comment) async {
    try {
      dynamic resultData = await super.post(
          "endorse", super.getApiUrls()[endorse]!, super.getAuthHeader(), <String, dynamic>{
        "endorsed_id": endorsedId,
        "endorsement_id": endorsementId,
        "endorsement_comment": comment
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in endorse repo => ${e.toString()}");
      return null;
    }
  }

  ///function to create a position on issue
  Future<GeneralResponseModel?>? createPositionOnIssueRepo(
      PositionOnIssueLocal positionOnIssueLocal) async {
    try {
      dynamic resultData = await super.post("createPositionOnIssue",
          super.getApiUrls()[createIssue]!, super.getAuthHeader(), <String, dynamic>{
        "page_id": positionOnIssueLocal.pageId,
        "title": positionOnIssueLocal.title,
        "description": positionOnIssueLocal.description?.description,
        "order_id": positionOnIssueLocal.orderId,
        "type": positionOnIssueLocal.isGeneral == 1
            ? IssueTypeEnums.general.name
            : IssueTypeEnums.custom.name,
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in create position on issue in repo=> ${e.toString()}");
      return null;
    }
  }

  ///function to create a position on issue
  Future<GeneralResponseModel?>? updatePositionOnIssueRepo(
      PositionOnIssueLocal positionOnIssueLocal) async {
    log(positionOnIssueLocal.orderId.toString());
    try {
      dynamic resultData = await super.post("updatePositionOnIssue",
          super.getApiUrls()[createIssue]!, super.getAuthHeader(), <String, dynamic>{
        "page_id": positionOnIssueLocal.pageId,
        "title": positionOnIssueLocal.title,
        "description": positionOnIssueLocal.description?.description,
        "order_id": positionOnIssueLocal.orderId,
        "type": positionOnIssueLocal.isGeneral == 1
            ? IssueTypeEnums.general.name
            : IssueTypeEnums.custom.name,
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in update position on issue in repo =>  ${e.toString()}");
      return null;
    }
  }

  ///delete position on issue
  ///
  deletePositionOnIssueRepo(int id) async {
    try {
      dynamic resultData = await super.delete("deletePositionOnIssue",
          Uri.parse("${super.getApiUrls()[deleteIssue]!}$id"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("delete position exception in repo=> ${e.toString()}");
      return null;
    }
  }

  ///delete position on issue
  ///
  getRelatedIssues(int id) async {
    try {
      dynamic resultData = await super.get(
          "positionOnIssuesRelated",
          super
              .getApiUrls()[positionOnIssuesRelated]!
              .replace(queryParameters: {"page_id": id.toString()}),
          super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("delete position exception in repo=> ${e.toString()}");
      return null;
    }
  }

  ///reorder position on issue
  ///
  reOrderPositionOnIssuesRepo(List<Map> issuesOrders) async {
    try {
      dynamic resultData = await super.post(
        "deletePositionOnIssue",
        super.getApiUrls()[reorderIssues]!,
        super.getAuthHeader(),
        <String, dynamic>{"orders": issuesOrders},
      );
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("reorder position on issues in repo=> ${e.toString()}");
      return null;
    }
  }

  ///become a volunteer repo
  ///
  becomeVolunteerRepo(LocalVolunteerModel volunteerLocal) async {
    LocalVolunteerModel localVolunteer = volunteerLocal;
    if (volunteerLocal.otherVolunteerType != null &&
        (volunteerLocal.otherVolunteerType?.isNotEmpty ?? false)) {
      localVolunteer.volunteerType?.removeWhere((element) => element == "-1");
      localVolunteer.volunteerType?.add(volunteerLocal.otherVolunteerType!);
    }
    try {
      dynamic resultData = await super.post(
        "becomeVolunteer",
        super.getApiUrls()[becomeVolunteer]!,
        super.getAuthHeader(),
        <String, dynamic>{
          "page_id": volunteerLocal.volunteerAbleModel?.pageId,
          "volunteer_work_types": localVolunteer.volunteerType,
          "message": localVolunteer.message
        },
      );
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("become volunteer repo exception => ${e.toString()}");
      return null;
    }
  }

  acceptOrDeclineVolunteer(String pageId, String status, String userId) async {
    try {
      dynamic resultData = await super.post(
        "becomeVolunteer",
        super.getApiUrls()[updateVolunteerStatus]!,
        super.getAuthHeader(),
        <String, dynamic>{"page_id": pageId, "user_id": userId, "status": status},
      );
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("accept/decline volunteer repo exception => ${e.toString()}");
      return null;
    }
  }

  ///get singe Volunteer
  getSingleVolunteerRepo(String pageId, String userId) async {
    try {
      dynamic resultData = await super.get(
        "getVolunteer",
        Uri.parse("${super.getApiUrls()[getVolunteer]!}?page_id=$pageId&user_id=$userId"),
        super.getAuthHeader(),
      );
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get volunteer repo exception => ${e.toString()}");
      return null;
    }
  }

  ///general multi part request
  Future<dynamic> multiPartRequestRepoFunction(http.MultipartRequest multiPartRequest) async {
    bool internetAvailable = await internetAvailabilityCheck(false);
    if (internetAvailable) {
      try {
        log("fields:${multiPartRequest.fields}");
        log("files:${multiPartRequest.files}");
        http.StreamedResponse streamedResponse = await multiPartRequest.send();
        var response = await http.Response.fromStream(streamedResponse);
        responseIsGoodCheck("multipart request", response);
        return jsonDecode(response.body);
      } catch (e) {
        Util.dismiss();
        log("Exception in multipart request repo${e.toString()}");
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar("internet_not_available".tr);
          return null;
        }
      }
    } else {
      return null;
    }
  }

  ///delete comment request
  ///

  deletePostRepoRequest(int id) async {
    try {
      dynamic resultData = await super.delete(
        "delete post",
        Uri.parse("${super.getApiUrls()[deletePost]!}$id"),
        super.getAuthHeader(),
      );
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in delete a post repo => ${e.toString()}");
      return null;
    }
  }

  ///delete comment request
  ///
  deleteCommentRepoRequest(int id) async {
    try {
      dynamic resultData = await super.delete(
        "delete comment",
        Uri.parse("${super.getApiUrls()[deleteComment]!}$id"),
        super.getAuthHeader(),
      );
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in delete a comment repo => ${e.toString()}");
      return null;
    }
  }

  ///Hide/show comment
  ///
  hideShowCommentRepo(int commentId, int statusId) async {
    try {
      dynamic resultData = await super.post(
          "hide/show comment",
          super.getApiUrls()[hideShowComment]!,
          super.getAuthHeader(),
          {"id": commentId, "status": statusId});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in hide/show a comment repo => ${e.toString()}");
      return null;
    }
  }

  ///Repo function to update the comment
  ///

  updateCommentRepoFunction(CommentModel commentModel) async {
    try {
      Map<String, dynamic> body = {
        "post_id": commentModel.postId,
        "comment_text": commentModel.text,
      };
      if (commentModel.parentId != null) {
        body.addAll({"parent_id": commentModel.parentId});
      }
      dynamic resultData = await super.patch(
          "updateComment",
          Uri.parse("${super.getApiUrls()[updateComment]!}${commentModel.id}"),
          super.getAuthHeader(),
          body);
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("exception in update comment repo=> ${e.toString()}");
      return null;
    }
  }

  ///get Comments listing on a post
  ///
  Future<GeneralResponseModel?>? getCommentListingRepo(int postId, int? page) async {
    try {
      dynamic resultData = await super.post(
          "getComments",
          super
              .getApiUrls()[getComments]!
              .replace(queryParameters: super.getCommentsQueryParams(page)),
          super.getAuthHeader(),
          <String, dynamic>{"post_id": postId});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in getting comments listing repo => ${e.toString()}");
      return null;
    }
  }

  ///delete media repo function
  ///
  Future<GeneralResponseModel?>? deleteMediaRepoFunction(List<int> mediaId) async {
    try {
      dynamic resultData = await super.post("deleteMedia", super.getApiUrls()[deleteMedia]!,
          super.getAuthHeader(), <String, dynamic>{"media_ids": mediaId});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in delete media repo function => ${e.toString()}");
      return null;
    }
  }

  ///turn on/off comments for post repo function
  ///
  Future<GeneralResponseModel?>? turnOnOffCommentsRepoFunction(
      int postId, int commentStatus) async {
    try {
      dynamic resultData = await super.post(
          "changeCommentsStatus",
          super.getApiUrls()[changeCommentStatus]!,
          super.getAuthHeader(),
          <String, dynamic>{"post_id": postId, "comments_status": commentStatus});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in on/off comments repo function => ${e.toString()}");
      return null;
    }
  }

  ///repo function to vote on a poll
  ///
  Future<GeneralResponseModel?>? repoFunctionToVoteOnPoll(
      int userId, int pollQuestionId, int pollAnswerId) async {
    try {
      dynamic resultData = await super.post(
          "voteOnPoll", super.getApiUrls()[voteOnPoll]!, super.getAuthHeader(), <String, dynamic>{
        "user_id": userId,
        "poll_question_id": pollQuestionId,
        "poll_answer_id": pollAnswerId,
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in vote on a poll repo => ${e.toString()}");
      return null;
    }
  }

  ///repo function to report a content or profile
  ///
  Future<GeneralResponseModel?>? reportTheContentRepo(LocalReportModel reportModel) async {
    try {
      Map<String, dynamic> body = {
        "reportable_id": reportModel.reportableId,
        "reportable_type": reportModel.reportableType,
      };
      if (reportModel.globalReportTypeModel?.id != null) {
        body.addAll({"issue_id": reportModel.globalReportTypeModel?.id});
      } else {
        body.addAll({
          "reason": reportModel.reason,
        });
      }
      dynamic resultData = await super
          .post("report", super.getApiUrls()[reportTheContent]!, super.getAuthHeader(), body);
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in report the content or profile => ${e.toString()}");
      return null;
    }
  }

  ///Add Member
  Future<GeneralResponseModel?>? addNewMemberRepo(
      LocalMemberModel localMemberModel, String pageId) async {
    try {
      dynamic resultData = await super.post(
          "addMember", super.getApiUrls()[addMember]!, super.getAuthHeader(), <String, dynamic>{
        "page_id": pageId,
        "email": localMemberModel.email,
        "address": localMemberModel.address,
      });
      log("result--> $resultData");
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in add new member repo => ${e.toString()}");
      return null;
    }
  }

  Future<GeneralResponseModel?> getMemberListRepo(String id) async {
    try {
      dynamic resultData = await super.get("get member",
          Uri.parse("${super.getApiUrls()[pageMember]!}?page_id=$id"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get member repo exception => ${e.toString()}");
      return null;
    }
  }

  ///Update Member status
  Future<GeneralResponseModel?> updateMemberStatusRepo(
      String userId, String pageId, String status) async {
    try {
      dynamic resultData = await super.post(
          "update member status",
          Uri.parse("${super.getApiUrls()[memberStatusUpdate]!}"),
          super.getAuthHeader(), <String, dynamic>{
        "user_id": userId,
        "page_id": pageId,
        "status": status,
      });
      log("status-->${resultData.toString()}");
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("update member status repo exception => ${e.toString()}");
      return null;
    }
  }

  Future<GeneralResponseModel?> getMemberVolunteer(String id) async {
    try {
      dynamic resultData = await super.get(
          "get member",
          Uri.parse("${super.getApiUrls()[getMembersVolunteer]!}?page_id=$id"),
          super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get member repo exception => ${e.toString()}");
      return null;
    }
  }

  Future<GeneralResponseModel?>? removeMemberRepo(String userId, String pageId) async {
    try {
      dynamic resultData = await super.post("removeMember", super.getApiUrls()[removeMember]!,
          super.getAuthHeader(), <String, dynamic>{
        "page_id": pageId,
        "user_id": userId,
      });
      log("-->$resultData");
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in remove member repo => ${e.toString()}");
      return null;
    }
  }
}
