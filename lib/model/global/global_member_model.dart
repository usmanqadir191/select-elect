class GlobalMemberModel {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? dob;
  String? address;
  String? about;
  int? partyAffiliationId;
  String? gender;
  String? phoneNumber;
  String? bannerImage;
  String? profileImage;
  int? followingsCount;
  int? followersCount;
  int? likersCount;
  int? likingsCount;
  int? endorsementsCount;
  int? endorsedCount;
  int? volunteersCount;
  bool? isLiked;
  bool? isFollowed;
  bool? isEndorsed;
  int? pageId;
  MembersPivot? membersPivot;
  bool? isSelectedForInvites;

  GlobalMemberModel(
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
      this.isSelectedForInvites = false,
      this.membersPivot});

  GlobalMemberModel.fromJson(Map<String, dynamic> json) {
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
    pageId = json['page_id'] != null && json['page_id'].runtimeType == String
        ? int.parse(json['page_id'])
        : json['page_id'];
    membersPivot = json['members_pivot'] != null
        ? MembersPivot.fromJson(json['members_pivot'])
        : null;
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
    if (membersPivot != null) {
      data['members_pivot'] = membersPivot!.toJson();
    }
    return data;
  }
}

class MembersPivot {
  String? role;
  String? designation;
  String? status;

  MembersPivot({this.role, this.designation, this.status});

  MembersPivot.fromJson(Map<String, dynamic> json) {
    role = json['role'];
    designation = json['designation'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['role'] = role;
    data['designation'] = designation;
    data['status'] = status;
    return data;
  }
}
