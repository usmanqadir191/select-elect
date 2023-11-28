import 'dart:developer';

import 'package:select_elect/model/global/states_models/global_volunteer_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/add_politician/verification_model.dart';
import 'package:select_elect/model/local/position_on_issue_local.dart';

class Page {
  Page(
      {this.id,
      this.name,
      this.displayName,
      this.profileImage,
      this.bannerImage,
      this.slug,
      this.email,
      this.phoneNumber,
      this.websiteLink,
      this.facebookLink,
      this.linkedInLink,
      this.twitterLink,
      this.youtubeLink,
      this.address,
      this.partyAffiliationId,
      this.pageTypeId,
      this.about,
      this.status,
      this.isOfficial,
      this.creationDate,
      this.pageableType,
      this.pageableId,
      this.pageDocument,
      this.followersCount = 0,
      this.followingsCount = 0,
      this.endorsementsCount = 0,
      this.endorsedCount = 0,
      this.likesCount = 0,
      this.likingsCount = 0,
      this.volunteersCount = 0,
      this.volunteeredCount = 0,
      this.isFollowed = false,
      this.isLiked = false,
      this.isEndorsed = false,
      this.isVolunteered = false,
      this.isUnderReview = false,
      this.createdBy,
      this.createdAt,
      this.updatedBy,
      this.user,
      this.tags,
      this.updatedAt});

  Page.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    displayName = json['display_name'];
    profileImage = json['profile_image'];
    bannerImage = json['banner_image'];
    slug = json['slug'];
    if (json['email'] != null) {
      if (json['email'].runtimeType == String) {
        email ??= [];
        email!.add(json['email']);
      } else {
        email = List<String>.from(json['email'].map((e) => e)).toList();
      }
    }
    if (json['phone_number'] != null) {
      if (json['phone_number'].runtimeType == String) {
        phoneNumber ??= [];
        phoneNumber?.add(json['phone_number']);
      } else {
        phoneNumber = List<String>.from(json['phone_number'].map((e) => e)).toList();
      }
    }
    if (json['page_document'] != null) {
      pageDocument = VerificationModel.fromJson(json['page_document']);
    } else {
      pageDocument = null;
    }
    websiteLink = json['website_link'];
    facebookLink = json['facebook_link'];
    linkedInLink = json['linked_in_link'];
    twitterLink = json['twitter_link'];
    youtubeLink = json['youtube_link'];
    address = json['address'];
    partyAffiliationId = json['party_affiliation_id'];
    pageTypeId = json['page_type_id'];
    about = json['about'];
    status = json['status'] ?? "non_verified";
    isOfficial = json['is_official'] ?? 0;
    creationDate = json['creation_date'];
    pageableType = json['pageable_type'];
    pageableId = json['pageable_id'];
    followersCount = json['followers_count'] ?? 0;
    followingsCount = json['followings_count'] ?? 0;
    endorsementsCount = json['endorsements_count'] ?? 0;
    endorsedCount = json['endorsed_count'] ?? 0;
    likesCount = json['likers_count'] ?? 0;
    likingsCount = json['likings_count'] ?? 0;
    volunteersCount = json['volunteers_count'] ?? 0;
    isLiked = json['is_liked'] ?? false;
    if (json['is_followed'] != null) {
      if (json['is_followed'].runtimeType == int) {
        isFollowed = json['is_followed'] == 1 ? true : false;
      } else {
        isFollowed = json['is_followed'] ?? false;
      }
    }
    isEndorsed = json['is_endorsed'] ?? false;
    isVolunteered = json['is_voluntered'] ?? false;
    isUnderReview = json['is_official'] == 1 ? false : true;
    if (json['position_issues'] != null &&
        (json['position_issues'].isNotEmpty ?? false)) {
      log("in position on issues section");
      positionOnIssues ??= [];
      positionOnIssues = List<PositionOnIssueLocal>.from(
          json['position_issues'].map((e) => PositionOnIssueLocal.fromJson(e))).toList();
      log("issues length:${positionOnIssues?.length}");
      if (positionOnIssues?.isNotEmpty ?? false) {
        positionOnIssues!.sort((issueFirst, issueSecond) => issueFirst
            .positionIssueOrder!.orderId!
            .compareTo(issueSecond.positionIssueOrder!.orderId!));
        positionOnIssues?.first.isOpened = true;
      }
    }
    if (json['volunteer'] != null && json['volunteer'] != "") {
      volunteerModel = GlobalVolunteerModel.fromJson(json['volunteer']);
    }
    user = json['user'] != null ? UserGlobal.fromJson(json['user']) : null;
    tags = json['tags'] != null && json['tags'] != []
        ? List<Tag>.from(json['tags'].map((e) => Tag.fromJson(e))).toList()
        : null;
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  int? id;
  String? name;
  String? displayName;
  String? profileImage;
  String? bannerImage;
  String? slug;
  List<String>? email;
  List<String>? phoneNumber;
  String? websiteLink;
  String? facebookLink;
  String? linkedInLink;
  String? twitterLink;
  String? youtubeLink;
  String? address;
  dynamic partyAffiliationId;
  dynamic pageTypeId;
  dynamic about;
  String? status;
  int? isOfficial;
  String? creationDate;
  String? pageableType;
  int? pageableId;
  VerificationModel? pageDocument;
  dynamic followersCount;
  dynamic followingsCount;
  dynamic endorsementsCount;
  dynamic endorsedCount;
  dynamic likesCount;
  dynamic likingsCount;
  dynamic volunteersCount;
  dynamic volunteeredCount;
  bool? isFollowed = false,
      isLiked = false,
      isEndorsed = false,
      isVolunteered = false,
      isUnderReview = false;
  List<PositionOnIssueLocal>? positionOnIssues;
  GlobalVolunteerModel? volunteerModel;
  int? createdBy;
  int? updatedBy;
  UserGlobal? user;
  List<Tag>? tags;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['display_name'] = displayName;
    map['profile_image'] = profileImage;
    map['banner_image'] = bannerImage;
    map['slug'] = slug;
    map['email'] = email;
    map['phone_number'] = phoneNumber;
    map['website_link'] = websiteLink;
    map['facebook_link'] = facebookLink;
    map['linked_in_link'] = linkedInLink;
    map['website_link'] = websiteLink;
    map['youtube_link'] = youtubeLink;
    map['address'] = address;
    map['party_affiliation_id'] = partyAffiliationId;
    map['page_type_id'] = pageTypeId;
    map['about'] = about;
    map['status'] = status;
    map['is_official'] = isOfficial;
    map['creation_date'] = creationDate;
    map['pageable_type'] = pageableType;
    map['pageable_id'] = pageableId;
    map['page_document'] = pageDocument?.toJson();
    map['followers_count'] = followersCount;
    map['endorsements_count'] = endorsementsCount;
    map['likes_count'] = likesCount;
    map['volunteers_count'] = volunteersCount;
    map['user'] = user;
    map['tags'] = tags;

    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}

class Tag {
  int? id;
  String? name;
  int? createdBy;
  int? updatedBy;
  Tag({this.id, this.name, this.createdBy, this.updatedBy});

  Tag.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['created_by'] = this.createdBy;
    data['updated_by'] = this.updatedBy;
    return data;
  }
}
