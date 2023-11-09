import 'package:select_elect/model/global/user_global.dart';

class GlobalJobListingModel {
  int? id;
  String? title;
  String? jobCategory;
  String? jobType;
  String? salaryType;
  String? description;
  String? minSalary;
  String? maxSalary;
  int? cityId;
  City? city;
  int? stateId;
  State? state;
  String? picture;
  String? email;
  String? expirationDate;
  int? userId;
  bool? isApplied;
  UserGlobal? user;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  GlobalJobListingModel(
      {this.id,
      this.title,
      this.jobCategory,
      this.jobType,
      this.salaryType,
      this.description,
      this.minSalary,
      this.maxSalary,
      this.cityId,
      this.city,
      this.stateId,
      this.state,
      this.picture,
      this.email,
      this.expirationDate,
      this.userId,
      this.isApplied,
      this.user,
      this.createdBy,
      this.updatedBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  GlobalJobListingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    jobCategory = json['job_category'];
    jobType = json['job_type'];
    salaryType = json['salary_type'];
    description = json['description'];
    minSalary = json['min_salary'];
    maxSalary = json['max_salary'];
    cityId = json['city_id'] != null && json['city_id'].runtimeType == String
        ? int.parse(json['city_id'])
        : json['city_id'];
    city = json['city'] != null ? City.fromJson(json['city']) : null;
    stateId = json['state_id'] != null && json['state_id'].runtimeType == String
        ? int.parse(json['state_id'])
        : json['state_id'];
    state = json['state'] != null ? State.fromJson(json['state']) : null;
    picture = json['picture'];
    email = json['email'];
    expirationDate = json['expiration_date'];
    userId = json['user_id'] != null && json['user_id'].runtimeType == String
        ? int.parse(json['user_id'])
        : json['user_id'];
    isApplied = json['is_applied'];
    user = json['user'] != null ? UserGlobal.fromJson(json['user']) : null;
    createdBy = json['created_by'] != null && json['created_by'].runtimeType == String
        ? int.parse(json['created_by'])
        : json['created_by'];
    updatedBy = json['updated_by'] != null && json['updated_by'].runtimeType == String
        ? int.parse(json['updated_by'])
        : json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['job_category'] = jobCategory;
    data['job_type'] = jobType;
    data['salary_type'] = salaryType;
    data['description'] = description;
    data['min_salary'] = minSalary;
    data['max_salary'] = maxSalary;
    data['city_id'] = cityId;
    if (city != null) {
      data['city'] = city!.toJson();
    }
    data['state_id'] = stateId;
    if (state != null) {
      data['state'] = state!.toJson();
    }
    data['picture'] = picture;
    data['email'] = email;
    data['expiration_date'] = expirationDate;
    data['user_id'] = userId;
    data['is_applied'] = isApplied;
    data['user'] = user;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}

class City {
  int? id;
  String? name;
  int? createdBy;
  int? updatedBy;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  City(
      {this.id,
      this.name,
      this.createdBy,
      this.updatedBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt});

  City.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class State {
  int? id;
  String? state;
  String? stateCode;

  State({this.id, this.state, this.stateCode});

  State.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    state = json['state'];
    stateCode = json['state_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['state'] = state;
    data['state_code'] = stateCode;
    return data;
  }
}
