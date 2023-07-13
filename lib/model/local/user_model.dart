class UserModel {
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? password;
  String? confirmPassword;
  bool? isAgeFactorChecked;

  UserModel(
      {this.firstName,
      this.lastName,
      this.email,
      this.phone,
      this.password,
      this.confirmPassword,
      this.isAgeFactorChecked = false});
}
