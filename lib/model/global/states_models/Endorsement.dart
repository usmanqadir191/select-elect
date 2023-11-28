import 'package:select_elect/model/global/page.dart';
//
// class Endorsement {
//   Endorsement({
//     this.id,
//     this.endorsedableType,
//     this.endorsedableId,
//     this.endorsementableType,
//     this.endorsementableId,
//     this.endorsementComment,
//     this.createdAt,
//     this.updatedAt,
//     this.deletedAt,
//     this.endorsementable,
//   });
//
//   Endorsement.fromJson(dynamic json) {
//     id = json['id'];
//     endorsedableType = json['endorsedable_type'];
//     endorsedableId = json['endorsedable_id'];
//     endorsementableType = json['endorsementable_type'];
//     endorsementableId = json['endorsementable_id'];
//     endorsementComment = json['endorsement_comment'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     deletedAt = json['deleted_at'];
//     endorsementable = json['endorsementable'] != null
//         ? UserGlobal.fromJson(json['endorsementable'])
//         : null;
//   }
//
//   int? id;
//   String? endorsedableType;
//   int? endorsedableId;
//   String? endorsementableType;
//   int? endorsementableId;
//   String? endorsementComment;
//   String? createdAt;
//   String? updatedAt;
//   dynamic deletedAt;
//   UserGlobal? endorsementable;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['id'] = id;
//     map['endorsedable_type'] = endorsedableType;
//     map['endorsedable_id'] = endorsedableId;
//     map['endorsementable_type'] = endorsementableType;
//     map['endorsementable_id'] = endorsementableId;
//     map['endorsement_comment'] = endorsementComment;
//     map['created_at'] = createdAt;
//     map['updated_at'] = updatedAt;
//     map['deleted_at'] = deletedAt;
//     if (endorsementable != null) {
//       map['endorsementable'] = endorsementable?.toJson();
//     }
//     return map;
//   }
// }

class EndorsementModel {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? profileImage;
  String? coverImage;
  String? dob;
  String? address;
  String? about;
  String? bannerImage;
  String? gender;
  int? partyAffiliationId;
  int? followersCount;
  int? followingsCount;
  int? volunteeredCount;
  int? likersCount;
  int? likingsCount;
  int? endorsementsCount;
  int? volunteersCount;
  int? endorsedCount;
  bool? isEndorsed;
  bool? isFollowed;
  bool? isLiked;
  String? createdAt;
  String? updatedAt;
  int? pageId;
  Page? page;
  List<EndorsedTo>? endorsedTo;

  EndorsementModel(
      {this.id,
      this.firstName,
      this.lastName,
      this.email,
      this.dob,
      this.address,
      this.about,
      this.partyAffiliationId,
      this.gender,
      this.phoneNumber,
      this.bannerImage,
      this.profileImage,
      this.followingsCount,
      this.followersCount,
      this.likersCount,
      this.likingsCount,
      this.endorsementsCount,
      this.endorsedCount,
      this.volunteersCount,
      this.isLiked,
      this.isFollowed,
      this.isEndorsed,
      this.pageId,
      this.page,
      this.endorsedTo});

  EndorsementModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    dob = json['dob'];
    address = json['address'];
    about = json['about'];
    partyAffiliationId = json['party_affiliation_id'];
    gender = json['gender'];
    phoneNumber = json['phone_number'];
    bannerImage = json['banner_image'];
    profileImage = json['profile_image'];
    followingsCount = json['followings_count'];
    followersCount = json['followers_count'];
    likersCount = json['likers_count'];
    likingsCount = json['likings_count'];
    endorsementsCount = json['endorsements_count'];
    endorsedCount = json['endorsed_count'];
    volunteersCount = json['volunteers_count'];
    isLiked = json['is_liked'];
    isFollowed = json['is_followed'];
    isEndorsed = json['is_endorsed'];
    pageId = json['page_id'];
    if (json['page'] != null) {
      page = Page.fromJson(json['page']);
    }
    if (json['endorsed_to'] != null) {
      endorsedTo = <EndorsedTo>[];
      json['endorsed_to'].forEach((v) {
        endorsedTo!.add(EndorsedTo.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['email'] = email;
    data['dob'] = dob;
    data['address'] = address;
    data['about'] = about;
    data['party_affiliation_id'] = partyAffiliationId;
    data['gender'] = gender;
    data['phone_number'] = phoneNumber;
    data['banner_image'] = bannerImage;
    data['profile_image'] = profileImage;
    data['followings_count'] = followingsCount;
    data['followers_count'] = followersCount;
    data['likers_count'] = likersCount;
    data['likings_count'] = likingsCount;
    data['endorsements_count'] = endorsementsCount;
    data['endorsed_count'] = endorsedCount;
    data['volunteers_count'] = volunteersCount;
    data['is_liked'] = isLiked;
    data['is_followed'] = isFollowed;
    data['is_endorsed'] = isEndorsed;
    data['page_id'] = pageId;
    data['page'] = page;
    if (endorsedTo != null) {
      data['endorsed_to'] = endorsedTo!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EndorsedTo {
  int? id;
  String? firstName;

  String? lastName;
  String? email;
  String? phoneNumber;
  String? profileImage;
  String? coverImage;
  String? dob;
  String? address;
  String? about;
  String? bannerImage;
  String? gender;
  int? partyAffiliationId;
  int? followersCount;
  int? followingsCount;
  int? volunteeredCount;
  int? likersCount;
  int? likingsCount;
  int? endorsementsCount;
  int? volunteersCount;
  int? endorsedCount;
  bool? isEndorsed;
  bool? isFollowed;
  bool? isLiked;
  String? createdAt;
  int? pageId;
  Pivot? pivot;

  EndorsedTo(
      {this.id,
      this.firstName,
      this.lastName,
      this.email,
      this.dob,
      this.address,
      this.about,
      this.partyAffiliationId,
      this.gender,
      this.phoneNumber,
      this.bannerImage,
      this.profileImage,
      this.followingsCount,
      this.followersCount,
      this.likersCount,
      this.likingsCount,
      this.endorsementsCount,
      this.endorsedCount,
      this.volunteersCount,
      this.isLiked,
      this.isFollowed,
      this.isEndorsed,
      this.pageId,
      this.pivot});

  EndorsedTo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    dob = json['dob'];
    address = json['address'];
    about = json['about'];
    partyAffiliationId = json['party_affiliation_id'];
    gender = json['gender'];
    phoneNumber = json['phone_number'];
    bannerImage = json['banner_image'];
    profileImage = json['profile_image'];
    followingsCount = json['followings_count'];
    followersCount = json['followers_count'];
    likersCount = json['likers_count'];
    likingsCount = json['likings_count'];
    endorsementsCount = json['endorsements_count'];
    endorsedCount = json['endorsed_count'];
    volunteersCount = json['volunteers_count'];
    isLiked = json['is_liked'];
    isFollowed = json['is_followed'];
    isEndorsed = json['is_endorsed'];
    pageId = json['page_id'];
    pivot = json['pivot'] != null ? Pivot.fromJson(json['pivot']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['email'] = email;
    data['dob'] = dob;
    data['address'] = address;
    data['about'] = about;
    data['party_affiliation_id'] = partyAffiliationId;
    data['gender'] = gender;
    data['phone_number'] = phoneNumber;
    data['banner_image'] = bannerImage;
    data['profile_image'] = profileImage;
    data['followings_count'] = followingsCount;
    data['followers_count'] = followersCount;
    data['likers_count'] = likersCount;
    data['likings_count'] = likingsCount;
    data['endorsements_count'] = endorsementsCount;
    data['endorsed_count'] = endorsedCount;
    data['volunteers_count'] = volunteersCount;
    data['is_liked'] = isLiked;
    data['is_followed'] = isFollowed;
    data['is_endorsed'] = isEndorsed;
    data['page_id'] = pageId;
    if (pivot != null) {
      data['pivot'] = pivot!.toJson();
    }
    return data;
  }
}

class Pivot {
  String? endorsementComment;
  String? createdAt;
  String? updatedAt;

  Pivot({this.endorsementComment, this.createdAt, this.updatedAt});

  Pivot.fromJson(Map<String, dynamic> json) {
    endorsementComment = json['endorsement_comment'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['endorsement_comment'] = endorsementComment;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
