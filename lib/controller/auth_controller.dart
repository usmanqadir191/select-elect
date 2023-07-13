import 'package:get/get.dart';
import 'package:select_elect/model/local/user_model.dart';

import '../helpers/enums.dart';

class AuthenticationController extends GetxController {
  Rx<UserModel> userLocaleModel = UserModel().obs;
  RxBool isEmailSelected = true.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
  }

  ///update user locale model
  ///
  updateUserLocaleModel(String? value, UserDataEnums typeEnum) {
    if (typeEnum == UserDataEnums.email) {
      userLocaleModel.value.email = value;
    } else if (typeEnum == UserDataEnums.fName) {
      userLocaleModel.value.firstName = value;
    } else if (typeEnum == UserDataEnums.lName) {
      userLocaleModel.value.lastName = value;
    } else if (typeEnum == UserDataEnums.password) {
      userLocaleModel.value.password = value;
    } else if (typeEnum == UserDataEnums.confirmPassword) {
      userLocaleModel.value.confirmPassword = value;
    } else if (typeEnum == UserDataEnums.phone) {
      userLocaleModel.value.phone = value;
    }
    update();
  }

  ///check change password button state
  isChangePasswordButtonActive() {
    if ((userLocaleModel.value.email?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.password?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.confirmPassword?.trim().isNotEmpty ?? false)) {
      return true;
    } else {
      false;
    }
  }

  ///check login with email button state
  isEmailLoginButtonActive() {
    if ((userLocaleModel.value.email?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.password?.trim().isNotEmpty ?? false)) {
      return true;
    } else {
      false;
    }
  }

  ///check signup with email button state
  isEmailSignUpButtonActive() {
    if ((userLocaleModel.value.firstName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.lastName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.email?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.isAgeFactorChecked == true) &&
        (userLocaleModel.value.password?.trim().isNotEmpty ?? false)) {
      return true;
    } else {
      false;
    }
  }

  ///check signup with phone button state
  isPhoneSignUpButtonActive() {
    if ((userLocaleModel.value.firstName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.lastName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.isAgeFactorChecked == true) &&
        (userLocaleModel.value.phone?.trim().isNotEmpty ?? false)) {
      return true;
    } else {
      false;
    }
  }

  ///check login with phone button state
  isPhoneLoginButtonActive() {
    if ((userLocaleModel.value.phone?.trim().isNotEmpty ?? false)) {
      return true;
    } else {
      false;
    }
  }

  ///toggle age factor button state
  toggleAgeFactorCheck() {
    userLocaleModel.value.isAgeFactorChecked =
        !userLocaleModel.value.isAgeFactorChecked!;
    update();
  }
}
