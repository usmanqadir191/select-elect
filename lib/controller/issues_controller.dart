import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/local/add_issue/add_issue_model.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';

class IssuesController extends GetxController with GetSingleTickerProviderStateMixin {
  RxInt selectIssueFilter = 0.obs;
  RxInt currentStep = 1.obs;
  Rx<VerificationModel> verificationModel = VerificationModel().obs;
  Rx<AddIssueModel> addIssue = AddIssueModel().obs;

  updateSelectIssueFilter(int val) {
    selectIssueFilter.value = val;
    update();
  }

  updateStep(int step) {
    if (step > 0 && step <= 8) {
      currentStep.value = step;
      update();
    }
  }

  String? checkForAddState() {
    if (currentStep.value == 1) {
      return AppTexts.next;
    } else if (currentStep.value == 2) {
      return AppTexts.submit;
    }

    return null;
  }
}
