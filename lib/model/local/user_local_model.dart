class UserLocalModel {
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? password;
  String? currentPassword;
  String? confirmPassword;
  String? signUpBy;
  String? accessToken;
  String? accessId;
  bool? isAgeFactorChecked;
  bool? isTermsChecked;

  UserLocalModel(
      {this.firstName,
      this.lastName,
      this.email,
      this.phone,
      this.password,
      this.currentPassword,
      this.confirmPassword,
      this.signUpBy,
      this.accessToken,
      this.accessId,
      this.isAgeFactorChecked = false,
      this.isTermsChecked = false});
}
