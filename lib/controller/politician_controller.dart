import 'dart:developer';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/model/local/add_politician/official_info_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/add_politician/politician_name_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';
import 'package:select_elect/model/local/admin_model.dart';
import 'package:select_elect/repositories/politician_repository.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PoliticianController extends GetxController
    with GetSingleTickerProviderStateMixin {
  PoliticianController({required this.isPrivateView});

  RxBool isPrivateView = true.obs;
  RxInt politicianId = 0.obs;
  TabController? tabController;

  ///locale objects or variables list => that we only use to take inputs from user
  Rx<AddPoliticianMD> localPoliticianModel = AddPoliticianMD().obs;
  Rx<PoliticalExperienceModel> localPoliticalExperience =
      PoliticalExperienceModel().obs;
  Rx<ProfessionalExperienceModel> localProfessionalExperience =
      ProfessionalExperienceModel().obs;
  Rx<VolunteerWorkExpModel> localVolunteerExperienceModel =
      VolunteerWorkExpModel().obs;
  Rx<EducationModel> localEducationModel = EducationModel().obs;
  Rx<VerificationModel> localVerificationModel = VerificationModel().obs;
  RxInt currentStep = 1.obs;
  Rx<adminData> addAdmin = adminData(0, "", "").obs;
  RxBool isAdminSelect = false.obs;
  RxBool issueAdd = false.obs;
  RxString selectDateOfBirth = ''.obs;
  RxString gender = "Male".obs;
  PoliticianRepository politicianRepository = PoliticianRepository();
  GlobalKey<FormState> politicianNamesKey = GlobalKey();
  GlobalKey<FormState> politicianOfficialKey = GlobalKey();
  TextEditingController dobController = TextEditingController();

  ///global models or variables list => that we use to hold server/APIs output
  ///no object or variable yet
  ///
  List<GlobalPoliticianModel>? globalPoliticians;
  GlobalPoliticianModel? politicianDetail;

  RxInt currentPoliticianId = 0.obs;

  @override
  void onInit() {
    tabController = TabController(length: 3, vsync: this);
    if (isPrivateView.isTrue) {
      getPoliticiansListingRequest();
    }
    super.onInit();
  }

  ///update current step
  ///
  updateStep(int step) {
    if (step > 0 && step <= 8) {
      currentStep.value = step;
      update();
    }
  }

  ///function to update GenderSelection
  ///
  updateGenderSelection(String value) {
    gender.value = value;
    update();
  }

  ///function to check the add politician button state
  ///
  String? checkForAddPoliticianButtonState() {
    if (currentStep.value == 1 || currentStep.value == 2) {
      return AppTexts.next;
    } else if (currentStep.value == 3) {
      if (localPoliticianModel.value.politicalExperiences == null ||
          localPoliticianModel.value.politicalExperiences?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 4) {
      if (localPoliticianModel.value.professionalExperiences == null ||
          localPoliticianModel.value.professionalExperiences?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 5) {
      if (localPoliticianModel.value.volunteerWorks == null ||
          localPoliticianModel.value.volunteerWorks?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 6) {
      if (localPoliticianModel.value.educations == null ||
          localPoliticianModel.value.educations?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 7) {
      if (localPoliticianModel.value.coverPhoto == null &&
          localPoliticianModel.value.profilePhoto == null) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 8) {
      return AppTexts.submit;
    }
    return null;
  }

  selectAdmin(adminData value) {
    addAdmin.value = value;
    update();
  }

  DateTime selectedDate = DateTime.now();

  Future<void> openCalender(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime(
            DateTime.now().year - 18,
            DateTime.now().month,
            DateTime.now().day,
            DateTime.now().minute,
            DateTime.now().second,
            DateTime.now().millisecond),
        firstDate: DateTime(1930),
        lastDate: DateTime(
            DateTime.now().year - 18,
            DateTime.now().month,
            DateTime.now().day,
            DateTime.now().minute,
            DateTime.now().second,
            DateTime.now().millisecond),
        builder: (context, Widget? child) => Theme(
              data: calenderThemeData,
              child: child!,
            ));

    if (picked != null && picked != selectedDate) {
      selectedDate = picked;
      var parse = DateTime.parse(selectedDate.toString());
      log(parse.toString());

      selectDateOfBirth.value = formatDate(parse, [
        yyyy,
        '-',
        mm,
        '-',
        dd,
      ]);
      dobController.text = selectDateOfBirth.value;
      update();
      addUpPoliticianOfficialInfo(
          selectDateOfBirth.value, PoliticianOfficialInfoEnums.dateOfBirth);
      log(selectDateOfBirth.value);
    }
  }

  /// update add politician model with names of politician
  ///
  updatePoliticianNames(dynamic value, PoliticianNameEnums parameterEnum) {
    localPoliticianModel.value.politicianNames ??= PoliticianNameMD();
    log("value => $value");
    log("enum => $parameterEnum");
    switch (parameterEnum) {
      case PoliticianNameEnums.prefix:
        localPoliticianModel.value.politicianNames?.prefix = value;
        update();
        break;
      case PoliticianNameEnums.firstName:
        localPoliticianModel.value.politicianNames?.firstName = value;
        update();
        break;
      case PoliticianNameEnums.middleName:
        localPoliticianModel.value.politicianNames?.middleName = value;
        update();
        break;
      case PoliticianNameEnums.lastName:
        localPoliticianModel.value.politicianNames?.lastName = value;
        update();
        break;
      case PoliticianNameEnums.suffix:
        localPoliticianModel.value.politicianNames?.suffix = value;
        update();
        break;
    }
  }

  /// update add politician model with the official info of politician
  ///
  addUpPoliticianOfficialInfo(
      dynamic value, PoliticianOfficialInfoEnums parameterEnum) {
    log("value => $value");
    log("enum => $parameterEnum");
    localPoliticianModel.value.officialInfo ??= OfficialInfoModel();
    switch (parameterEnum) {
      case PoliticianOfficialInfoEnums.about:
        localPoliticianModel.value.officialInfo?.about = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.email:
        localPoliticianModel.value.officialInfo?.email = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.dateOfBirth:
        localPoliticianModel.value.officialInfo?.dateOfBirth = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.phoneNumber:
        localPoliticianModel.value.officialInfo?.phoneNumber = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.streetAddress:
        localPoliticianModel.value.officialInfo?.streetAddress = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.gender:
        localPoliticianModel.value.officialInfo?.gender = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.officialWebsite:
        localPoliticianModel.value.officialInfo?.officialWebsite = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.facebookLink:
        localPoliticianModel.value.officialInfo?.facebookLink = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.twitterLink:
        localPoliticianModel.value.officialInfo?.twitterLink = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.linkedInLink:
        localPoliticianModel.value.officialInfo?.linkedinLink = value;
        update();
        break;
      case PoliticianOfficialInfoEnums.youtubeLink:
        localPoliticianModel.value.officialInfo?.youtubeLink = value;
        update();
        break;
      default:
        {
          log("we couldn't detect the type of $value");
          break;
        }
    }
  }

  ///validate politician names form
  ///
  bool validatePoliticianNamesForm() {
    if (politicianNamesKey.currentState!.validate()) {
      politicianNamesKey.currentState?.save();
      return true;
    } else {
      return false;
    }
  }

  ///validate politician official info form
  ///
  bool validatePoliticianOfficialInfoForm() {
    if (politicianOfficialKey.currentState!.validate()) {
      politicianOfficialKey.currentState?.save();
      return true;
    } else {
      return false;
    }
  }

  ///check for add professional experience button's state
  ///
  bool checkProfessionalExperienceFormButtonState() {
    if (localProfessionalExperience.value.startYear != null &&
        localProfessionalExperience.value.endYear != null &&
        localProfessionalExperience.value.jobTitle != null &&
        localProfessionalExperience.value.company != null &&
        localProfessionalExperience.value.state != null) {
      return true;
    } else {
      return false;
    }
  }

  ///validate politician professional experience form
  ///
  bool validateProfessionalExperienceForm() {
    if (politicianOfficialKey.currentState!.validate()) {
      politicianOfficialKey.currentState?.save();
      return true;
    } else {
      return false;
    }
  }

  ///validate politician education form
  ///
  bool validateEducationForm() {
    if (politicianOfficialKey.currentState!.validate()) {
      politicianOfficialKey.currentState?.save();
      return true;
    } else {
      return false;
    }
  }

  ///validate politician volunteer work form
  ///
  bool validateVolunteerForm() {
    if (politicianOfficialKey.currentState!.validate()) {
      politicianOfficialKey.currentState?.save();
      return true;
    } else {
      return false;
    }
  }

  /// validate political experience
  bool validatePoliticalExperienceForm() {
    if (politicianOfficialKey.currentState!.validate()) {
      politicianOfficialKey.currentState?.save();
      return true;
    } else {
      return false;
    }
  }

  ///check for add education details button's state
  ///
  bool checkAddEducationFormButtonState() {
    if (localEducationModel.value.startYear != null &&
        localEducationModel.value.endYear != null &&
        localEducationModel.value.degreeTitle != null &&
        localEducationModel.value.schoolOrInstitute != null) {
      return true;
    } else {
      return false;
    }
  }

  ///check for add volunteer experience button's state
  ///
  bool checkAddVolunteerExperienceFormButtonState() {
    if (localVolunteerExperienceModel.value.startYear != null &&
        localVolunteerExperienceModel.value.endYear != null &&
        localVolunteerExperienceModel.value.state != null &&
        localVolunteerExperienceModel.value.volunteerTitle != null) {
      return true;
    } else {
      return false;
    }
  }

  ///check for add political experience button's state
  ///
  bool checkAddPoliticalExperienceFormButtonState() {
    if (localPoliticalExperience.value.startYear != null &&
        localPoliticalExperience.value.endYear != null &&
        localPoliticalExperience.value.typeOfElection != null &&
        localPoliticalExperience.value.state != null &&
        localPoliticalExperience.value.position != null &&
        localPoliticalExperience.value.partyAffiliation != null) {
      return true;
    } else {
      return false;
    }
  }

  ///function to clear locale forms and listing
  ///of politician education and experiences
  ///
  clearLocaleExperiencesFormsAndListing() {
    currentPoliticianId.value = 0;
    localPoliticianModel.value = AddPoliticianMD();
    localPoliticalExperience.value = PoliticalExperienceModel();
    localVolunteerExperienceModel.value = VolunteerWorkExpModel();
    localProfessionalExperience.value = ProfessionalExperienceModel();
    localEducationModel.value = EducationModel();
    localVerificationModel.value = VerificationModel();
    update();
  }

  ///dispose dob controller
  ///
  disposeBobController() {
    dobController.dispose();
  }

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------POLITICIAN REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///create politician
  ///
  Future<GeneralResponseModel?> createPoliticianRequest(
      AddPoliticianMD addPoliticianMD) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await politicianRepository.createPoliticianRepo(addPoliticianMD);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      currentPoliticianId.value = generalResponseModel.data['id'];
      localPoliticianModel.value.politicianNames = PoliticianNameMD();
      localPoliticianModel.value.officialInfo = OfficialInfoModel();
      dobController.clear();
      localPoliticianModel.value.is18YearsOld = false;
      localPoliticianModel.value.isAmericanCitizen = false;
      getPoliticiansListingRequest();
      Util.dismiss();
      updateStep(currentStep.value + 1);
      update();
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///get politicians listing
  ///
  getPoliticiansListingRequest() async {
    GeneralResponseModel? generalResponseModel =
        await politicianRepository.getPoliticiansRepo();
    if (generalResponseModel?.status?.success == true) {
      globalPoliticians = List<GlobalPoliticianModel>.from(generalResponseModel
          ?.data
          .map((e) => GlobalPoliticianModel.fromJson(e))).toList();
      update();
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
  }

  ///get politician detail
  ///
  getPoliticianDetailRequest(int id) async {
    currentPoliticianId.value = id;
    try {
      GeneralResponseModel? generalResponseModel =
          await politicianRepository.getPoliticianDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        politicianDetail =
            GlobalPoliticianModel.fromJson(generalResponseModel?.data ?? {});
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        politicianDetail = GlobalPoliticianModel();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        politicianDetail = GlobalPoliticianModel();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in politician detail request => ${e.toString()}");
      politicianDetail = GlobalPoliticianModel();
    }
    update();
  }

  ///add professional experience
  ///
  addProfessionalExperienceRequest(
      ProfessionalExperienceModel professionalExperienceModel) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await politicianRepository
          .addProfessionalExperienceRepo(professionalExperienceModel);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        localPoliticianModel.value.isAddingProfessionalExp = false;
        localPoliticianModel.value.professionalExperiences ??= [];
        localPoliticianModel.value.professionalExperiences?.add(
            ProfessionalExperienceModel.fromJson(generalResponseModel.data));
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in add professional experience request => ${e.toString()}");
      Util.dismiss();
    }
    update();
  }

  ///add educational details
  ///
  addEducationRequest(EducationModel educationModel) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await politicianRepository
          .addEducationalAchievementsRepo(educationModel);
      if (generalResponseModel?.status?.success == true) {
        localPoliticianModel.value.isAddingEducation = false;
        localPoliticianModel.value.educations ??= [];
        localPoliticianModel.value.educations
            ?.add(EducationModel.fromJson(generalResponseModel?.data));
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in add education details request => ${e.toString()}");
      Util.dismiss();
    }
    update();
  }

  ///add volunteer detail of a politician
  ///
  addVolunteerDetailRequest(VolunteerWorkExpModel volunteerWorkExpModel) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await politicianRepository
          .addVolunteerDetailRepo(volunteerWorkExpModel);
      if (generalResponseModel?.status?.success == true) {
        localPoliticianModel.value.isAddingVolunteerExp = false;
        localVolunteerExperienceModel.value = VolunteerWorkExpModel();
        localPoliticianModel.value.volunteerWorks ??= [];
        localPoliticianModel.value.volunteerWorks
            ?.add(VolunteerWorkExpModel.fromJson(generalResponseModel?.data));
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in add volunteer experience request => ${e.toString()}");
      Util.dismiss();
    }
    update();
  }

  ///add volunteer detail of a politician
  ///
  addPoliticalExperienceRequest(
      PoliticalExperienceModel politicalExperienceModel) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await politicianRepository
          .addPoliticalExperienceRepo(politicalExperienceModel);
      if (generalResponseModel?.status?.success == true) {
        localPoliticianModel.value.isAddingPoliticalExperience = false;
        localPoliticalExperience.value = PoliticalExperienceModel();
        localPoliticianModel.value.politicalExperiences ??= [];
        localPoliticianModel.value.politicalExperiences?.add(
            PoliticalExperienceModel.fromJson(generalResponseModel?.data));
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in add political experience request => ${e.toString()}");
      Util.dismiss();
    }
    update();
  }
}
