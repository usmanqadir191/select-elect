class GlobalPoliticianModel {
  GlobalPoliticianModel({
    this.id,
    this.gender,
    this.firstName,
    this.middleName,
    this.lastName,
    this.suffix,
    this.prefix,
    this.dob,
    this.page,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
  });

  GlobalPoliticianModel.fromJson(dynamic json) {
    id = json['id'];
    gender = json['gender'];
    firstName = json['first_name'];
    middleName = json['middle_name'];
    lastName = json['last_name'];
    suffix = json['suffix'];
    prefix = json['prefix'];
    dob = json['dob'];
    page = json['page'] != null ? Page.fromJson(json['page']) : null;
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  int? id;
  String? gender;
  String? firstName;
  dynamic middleName;
  String? lastName;
  dynamic suffix;
  dynamic prefix;
  String? dob;
  Page? page;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['gender'] = gender;
    map['first_name'] = firstName;
    map['middle_name'] = middleName;
    map['last_name'] = lastName;
    map['suffix'] = suffix;
    map['prefix'] = prefix;
    map['dob'] = dob;
    if (page != null) {
      map['page'] = page?.toJson();
    }
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}

class Page {
  Page({
    this.name,
    this.displayName,
    this.profileImage,
    this.bannerImage,
    this.slug,
    this.email,
    this.phoneNumber,
    this.websiteLink,
    this.address,
    this.partyAffiliationId,
    this.pageTypeId,
    this.about,
    this.status,
    this.isOfficial,
    this.creationDate,
    this.pageableType,
    this.pageableId,
    this.followersCount,
    this.endorsementsCount,
    this.likesCount,
    this.volunteersCount,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
  });

  Page.fromJson(dynamic json) {
    name = json['name'];
    displayName = json['display_name'];
    profileImage = json['profile_image'];
    bannerImage = json['banner_image'];
    slug = json['slug'];
    email = json['email'];
    phoneNumber = json['phone_number'];
    websiteLink = json['website_link'];
    address = json['address'];
    partyAffiliationId = json['party_affiliation_id'];
    pageTypeId = json['page_type_id'];
    about = json['about'];
    status = json['status'];
    isOfficial = json['is_official'];
    creationDate = json['creation_date'];
    pageableType = json['pageable_type'];
    pageableId = json['pageable_id'];
    followersCount = json['followers_count'];
    endorsementsCount = json['endorsements_count'];
    likesCount = json['likes_count'];
    volunteersCount = json['volunteers_count'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  dynamic name;
  dynamic displayName;
  dynamic profileImage;
  dynamic bannerImage;
  dynamic slug;
  dynamic email;
  dynamic phoneNumber;
  dynamic websiteLink;
  String? address;
  dynamic partyAffiliationId;
  dynamic pageTypeId;
  dynamic about;
  String? status;
  int? isOfficial;
  String? creationDate;
  String? pageableType;
  int? pageableId;
  dynamic followersCount;
  dynamic endorsementsCount;
  dynamic likesCount;
  dynamic volunteersCount;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['display_name'] = displayName;
    map['profile_image'] = profileImage;
    map['banner_image'] = bannerImage;
    map['slug'] = slug;
    map['email'] = email;
    map['phone_number'] = phoneNumber;
    map['website_link'] = websiteLink;
    map['address'] = address;
    map['party_affiliation_id'] = partyAffiliationId;
    map['page_type_id'] = pageTypeId;
    map['about'] = about;
    map['status'] = status;
    map['is_official'] = isOfficial;
    map['creation_date'] = creationDate;
    map['pageable_type'] = pageableType;
    map['pageable_id'] = pageableId;
    map['followers_count'] = followersCount;
    map['endorsements_count'] = endorsementsCount;
    map['likes_count'] = likesCount;
    map['volunteers_count'] = volunteersCount;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
