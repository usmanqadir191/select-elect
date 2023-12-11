class JobSearchModel {
  int? state;
  int? city;
  String? cityName;
  String? stateName;
  String? jobTitle;
  String? posterType;
  String? posterName;
  String? jobType;
  String? salaryType;
  String? minSalary;
  String? maxSalary;
  JobSearchModel({
    this.state,
    this.city,
    this.cityName,
    this.stateName,
    this.jobTitle,
    this.posterType,
    this.posterName,
    this.jobType,
    this.salaryType,
    this.minSalary,
    this.maxSalary,
  });
}
