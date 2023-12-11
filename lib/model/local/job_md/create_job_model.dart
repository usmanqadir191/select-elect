class CreateJobModel {
  String? jobTitle;
  String? category;
  String? jobType;
  String? salaryType;
  String? minSalary;
  String? maxSalary;
  String? expiresAt;
  String? states;
  String? city;
  String? jobDescription;
  String? email;

  CreateJobModel({
    this.jobTitle,
    this.category,
    this.jobType,
    this.salaryType,
    this.minSalary,
    this.maxSalary,
    this.expiresAt,
    this.states,
    this.city,
    this.jobDescription,
    this.email,
  });
}
