import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/user_model.dart';
import 'package:select_elect/repositeries/auth_repository.dart';
import 'package:select_elect/utils/util.dart';

class AuthApiController extends GetxController implements GetxService {
  RxBool isGuest = true.obs;
  AuthenticationRepository authenticationRepository =
      AuthenticationRepository();

  updateIsGuest(bool value) {
    isGuest.value = value;
    update();
  }

  Future<GeneralResponseModel?> signUpWithEmail(UserModel userModel) async {
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.signUpWithEmailRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true)) {
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }
}
