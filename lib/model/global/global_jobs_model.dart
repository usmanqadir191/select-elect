class GlobalJobsModel {
  int? id;
  String? title;
  String? jobCategory;
  String? jobType;
  String? salaryType;
  String? description;
  String? minSalary;
  String? maxSalary;
  String? cityId;
  String? stateId;
  String? picture;
  String? email;
  String? expirationDate;
  String? userId;
  bool? isApplied;
  String? createdBy;
  String? updatedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  GlobalJobsModel(
      {this.id,
      this.title,
      this.jobCategory,
      this.jobType,
      this.salaryType,
      this.description,
      this.minSalary,
      this.maxSalary,
      this.cityId,
      this.stateId,
      this.picture,
      this.email,
      this.expirationDate,
      this.userId,
      this.isApplied,
      this.createdBy,
      this.updatedBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  GlobalJobsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    jobCategory = json['job_category'];
    jobType = json['job_type'];
    salaryType = json['salary_type'];
    description = json['description'];
    minSalary = json['min_salary'];
    maxSalary = json['max_salary'];
    cityId = json['city_id'];
    stateId = json['state_id'];
    picture = json['picture'];
    email = json['email'];
    expirationDate = json['expiration_date'];
    userId = json['user_id'];
    isApplied = json['is_applied'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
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
    data['state_id'] = stateId;
    data['picture'] = picture;
    data['email'] = email;
    data['expiration_date'] = expirationDate;
    data['user_id'] = userId;
    data['is_applied'] = isApplied;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
