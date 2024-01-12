import 'package:hive_flutter/hive_flutter.dart';
import 'package:select_elect/model/global/page.dart';

part 'user_global.g.dart';

@HiveType(typeId: 1)
class UserGlobal {
  UserGlobal(
      {this.id,
      this.firstName,
      this.lastName,
      this.email,
      this.phoneNumber,
      this.dob,
      this.gender,
      this.address,
      this.about,
      this.partyAffiliationId,
      this.profileImage,
      this.coverImage,
      this.followersCount,
      this.followingsCount,
      this.endorsedCount,
      this.endorsementCount,
      this.volunteeredCount,
      this.isFollowed = false,
      this.isLiked = false,
      this.createdAt,
      this.updatedAt,
      this.pageId,
      this.page,
      this.isEndorsed,
      this.isDeactivated});

  UserGlobal.fromJson(dynamic json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    phoneNumber = json['phone_number'];
    dob = json['dob'];
    gender = json['gender'];
    partyAffiliationId = int.parse(json['party_affiliation_id']?.toString() ?? "0");
    address = json['address'];
    about = json['about'];
    profileImage = json['profile_image'];
    coverImage = json['banner_image'];
    followersCount = json['followers_count'] ?? 0;
    followingsCount = json['followings_count'] ?? 0;
    volunteeredCount = json['volunteered_count'] ?? json['volunteers_count'] ?? 0;
    endorsedCount = json['endorsed_count'] ?? 0;
    endorsementCount = json['endorsements_count'] ?? 0;
    isEndorsed = json['is_endorsed'] ?? false;
    if (json['is_followed'] != null) {
      if (json['is_followed'].runtimeType == int) {
        isFollowed = json['is_followed'] == 1 ? true : false;
      } else {
        isFollowed = json['is_followed'] ?? false;
      }
    }
    isLiked = json['is_liked'] ?? false;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    pageId = json['page_id'];
    if (json['page'] != null) {
      page = Page.fromJson(json['page']);
    }
    isDeactivated = json['is_deactivated'] ?? 0;
  }

  @HiveField(1)
  int? id;
  @HiveField(2)
  String? firstName;
  @HiveField(3)
  String? lastName;
  @HiveField(4)
  String? email;
  @HiveField(5)
  String? phoneNumber;
  @HiveField(6)
  String? profileImage;
  @HiveField(7)
  String? coverImage;
  @HiveField(8)
  String? dob;
  @HiveField(9)
  String? address;
  @HiveField(10)
  String? about;
  @HiveField(11)
  String? gender;
  @HiveField(12)
  int? partyAffiliationId;
  @HiveField(13)
  int? followersCount;
  @HiveField(14)
  int? followingsCount;
  @HiveField(15)
  int? volunteeredCount;
  @HiveField(16)
  int? endorsedCount;
  @HiveField(17)
  bool? isFollowed;
  @HiveField(18)
  bool? isLiked;
  @HiveField(19)
  String? createdAt;
  @HiveField(20)
  String? updatedAt;
  @HiveField(21)
  int? pageId;
  @HiveField(22)
  Page? page;
  @HiveField(23)
  int? endorsementCount;
  @HiveField(24)
  bool? isEndorsed;
  @HiveField(25)
  int? isDeactivated;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['first_name'] = firstName;
    map['last_name'] = lastName;
    map['email'] = email;
    if (phoneNumber != null) {
      map['phone_number'] = phoneNumber;
    }
    if (profileImage != null) {
      map['profile_image'] = profileImage;
    }
    if (coverImage != null) {
      map['cover_image'] = coverImage;
    }
    map['dob'] = dob;
    map['address'] = address;
    map['about'] = about;
    map['party_affiliation_id'] = partyAffiliationId;
    map['followers_count'] = followersCount;
    map['followings_count'] = followingsCount;
    map['endorsed_count'] = endorsedCount;
    map['endorsements_count'] = endorsementCount;
    map['volunteered_count'] = volunteeredCount;
    map['is_followed'] = isFollowed;
    map['is_endorsed'] = isEndorsed;
    map['is_liked'] = isLiked;
    map['gender'] = gender;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['page_id'] = pageId;
    if (page != null) {
      map['page'] = page?.toJson();
    }
    map['is_deactivated'] = isDeactivated;
    return map;
  }
}
