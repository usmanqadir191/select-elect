import 'dart:developer';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/discover/discover_politician.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/page.dart' as page;
import 'package:select_elect/model/global/states_models/following.dart';
import 'package:select_elect/model/global/states_models/global_volunteer_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/announce_candidacy_model.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/model/local/add_politician/official_info_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/add_politician/politician_name_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/model/local/add_politician/verification_model.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';
import 'package:select_elect/model/local/admin_model.dart';
import 'package:select_elect/model/local/position_on_issue_local.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/repositories/politician_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PoliticianController extends GetxController
    with GetSingleTickerProviderStateMixin {
  PoliticianController({required this.isPrivateView});

  RxBool isPrivateView = true.obs;
  RxInt politicianId = 0.obs;
  RxInt currentPageId = 0.obs;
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
  Rx<VerificationModel> localVerificationModel = VerificationModel(
          documentType: VerificationDocumentsEnums.passport_id.name)
      .obs;
  Rx<AnnounceCandidacyModel> localAnnounceCandidacy =
      AnnounceCandidacyModel().obs;
  RxInt currentStep = 1.obs;
  Rx<AdminData> addAdmin = AdminData(0, "", "").obs;
  RxBool isAdminSelect = false.obs;
  RxBool issueAdd = false.obs;
  RxString selectDateOfBirth = ''.obs;
  RxString gender = "Male".obs;
  RxBool isProfilePublic = true.obs;
  PoliticianRepository politicianRepository = PoliticianRepository();
  GlobalKey<FormState> politicianNamesKey = GlobalKey();
  GlobalKey<FormState> politicianOfficialKey = GlobalKey();
  TextEditingController dobController = TextEditingController();
  GlobalPaginationModel myPoliticiansListingPagination =
      GlobalPaginationModel();
  GlobalPaginationModel followingPoliticiansPagination =
      GlobalPaginationModel();
  RxBool isProfileUnderReview = true.obs;
  TextEditingController positionController = TextEditingController();

  Rx<PositionOnIssueLocal>? positionOnIssueLocal = PositionOnIssueLocal().obs;
  RxString selectAdminRole = "Editor".obs;

  ///listing scroll controllers
  ///
  ScrollController myPoliticiansScrollController = ScrollController();
  ScrollController followingPoliticiansScrollController = ScrollController();

  ///global models or variables list => that we use to hold server/APIs output
  ///no object or variable yet
  ///
  Following? lastUnFollowedObject;
  List<GlobalPoliticianModel>? globalPoliticians;
  List<Following>? followingPoliticians;
  GlobalPoliticianModel? politicianDetail;
  GlobalPoliticianModel? myProfileDetails;
  Rx<PoliticalExperienceModel> currentPositionStatus =
      PoliticalExperienceModel().obs;

  GlobalPaginationModel? timelinePagination = GlobalPaginationModel();
  GlobalPaginationModel? myTimelinePagination = GlobalPaginationModel();
  List<GlobalTimelineModel>? myTimelineListing;
  List<GlobalTimelineModel>? timelineListing;

  RxInt currentPoliticianId = 0.obs;

  @override
  void onInit() {
    lastUnFollowedObject = null;
    tabController = TabController(length: 2, vsync: this);
    if (isPrivateView.isTrue) {
      getPoliticiansListingRequest();
      getFollowingPoliticiansListing(
          Get.find<UserController>().userModel.value.id!);
      addListenerToPoliticiansScrolling();
    }
    super.onInit();
  }

  ///update profile privacy function
  ///
  updateProfilePrivacy(bool value) {
    isProfilePublic.value = value;
    update();
  }

  ///adding listeners to listings
  ///

  ///adding scrolling listener to my py politicians
  ///listing scroll controller
  ///
  addListenerToPoliticiansScrolling() {
    myPoliticiansScrollController.addListener(() {
      if (myPoliticiansScrollController.position.maxScrollExtent ==
          myPoliticiansScrollController.position.pixels) {
        if (myPoliticiansListingPagination.currentPage! <
            myPoliticiansListingPagination.lastPage!) {
          getPoliticiansListingRequest(updatePage: true);
        }
      }
    });
  }

  ///adding scrolling listener to my py politicians
  ///listing scroll controller
  ///
  addListenerToFollowingPoliticiansScrolling() {
    followingPoliticiansScrollController.addListener(() {
      if (followingPoliticiansScrollController.position.maxScrollExtent ==
          followingPoliticiansScrollController.position.pixels) {
        if (followingPoliticiansPagination.currentPage! <
            followingPoliticiansPagination.lastPage!) {
          getFollowingPoliticiansListing(
              Get.find<UserController>().userModel.value.id!,
              updatePage: true);
        }
      }
    });
  }

  ///update current step
  ///
  updateStep(int step) {
    if (step > 0 && step <= 9) {
      currentStep.value = step;
      update();
    }
  }

  ///update is profile underReview
  ///
  closeUnderReviewMessage() {
    politicianDetail?.page?.isUnderReview = false;
    update();
  }

  ///function to update GenderSelection
  ///
  updateGenderSelection(String value) {
    gender.value = value;
    update();
  }

  ///on page view change function
  ///
  onPageViewChange(int page, GlobalTimelineModel? globalTimelineModel) {
    int? index = timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelineListing?[index].currentVisibleMedia = page + 1;
    }
    update();
  }

  ///post caption read more on tap to read the complete caption of post
  ///
  readMorePostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelineListing?[index].isExpanded = true;
    }
    update();
  }

  ///post caption read less on tap to hide the most part of caption
  ///
  readLessPostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelineListing?[index].isExpanded = false;
    }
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
      ///TODO to show relative text for announce candidacy
      return AppTexts.skip;
    } else if (currentStep.value == 5) {
      if (localPoliticianModel.value.professionalExperiences == null ||
          localPoliticianModel.value.professionalExperiences?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 6) {
      if (localPoliticianModel.value.volunteerWorks == null ||
          localPoliticianModel.value.volunteerWorks?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 7) {
      if (localPoliticianModel.value.educations == null ||
          localPoliticianModel.value.educations?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 8) {
      if (localPoliticianModel.value.coverPhoto == null &&
          localPoliticianModel.value.profilePhoto == null) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 9) {
      return AppTexts.submit;
    }
    return null;
  }

  selectAdmin(AdminData value) {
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

  ///validate politician names form
  ///
  bool checkForPoliticianNamesUpdateButtonState() {
    if ((localPoliticianModel.value.politicianNames?.firstName
                ?.trim()
                .isNotEmpty ??
            false) &&
        (localPoliticianModel.value.politicianNames?.lastName
                ?.trim()
                .isNotEmpty ??
            false)) {
      return true;
    } else {
      return false;
    }
  }

  ///validate politician names form
  ///
  bool checkForPoliticianOfficialInfoUpdateButtonState() {
    if ((localPoliticianModel.value.officialInfo?.about?.trim().isNotEmpty ??
            false) &&
        (localPoliticianModel.value.officialInfo?.dateOfBirth
                ?.trim()
                .isNotEmpty ??
            false)) {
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

  ///validate announce candidacy form
  ///
  bool validateAnnounceCandidacyForm() {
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
        localPoliticalExperience.value.positionName != null) {
      return true;
    } else {
      return false;
    }
  }

  ///check for add political experience button's state
  ///
  bool checkAnnounceCandidacyFormButtonState() {
    if (localAnnounceCandidacy.value.positionLevel?.id == 1) {
      if (localAnnounceCandidacy.value.electionYear != null &&
          localAnnounceCandidacy.value.positionLevel != null &&
          localAnnounceCandidacy.value.position != null) {
        return true;
      } else {
        return false;
      }
    } else if (localAnnounceCandidacy.value.positionLevel?.id == 2) {
      if (localAnnounceCandidacy.value.electionYear != null &&
          localAnnounceCandidacy.value.positionLevel != null &&
          localAnnounceCandidacy.value.state != null &&
          localAnnounceCandidacy.value.position != null) {
        return true;
      } else {
        return false;
      }
    } else if (localAnnounceCandidacy.value.positionLevel?.id == 3) {
      if (localAnnounceCandidacy.value.electionYear != null &&
          localAnnounceCandidacy.value.positionLevel != null &&
          localAnnounceCandidacy.value.state != null &&
          localAnnounceCandidacy.value.county != null &&
          localAnnounceCandidacy.value.position != null) {
        return true;
      } else {
        return false;
      }
    }
    return false;
  }

  ///function to clear locale forms and listing
  ///of politician education and experiences
  ///
  clearLocaleExperiencesFormsAndListing() {
    currentPoliticianId.value = 0;
    currentPageId.value = 0;
    localPoliticianModel.value = AddPoliticianMD();
    localPoliticalExperience.value = PoliticalExperienceModel();
    localVolunteerExperienceModel.value = VolunteerWorkExpModel();
    localProfessionalExperience.value = ProfessionalExperienceModel();
    localEducationModel.value = EducationModel();
    localVerificationModel.value = VerificationModel();
    update();
  }

  ///get latest political experience from experiences list
  ///
  getPoliticalExperienceFromList() {
    currentPositionStatus.value =
        ((politicianDetail?.politicalExperiences?.isNotEmpty ?? false)
            ? politicianDetail?.politicalExperiences!.first
            : PoliticalExperienceModel())!;
    for (PoliticalExperienceModel politicalExperience
        in (politicianDetail?.politicalExperiences ?? [])) {
      if (int.parse(currentPositionStatus.value.endYear!) <
          int.parse(politicalExperience.endYear!)) {
        currentPositionStatus.value = politicalExperience;
        update();
        return currentPositionStatus.value;
      }
    }
    update();
  }

  ///dispose dob controller
  ///
  disposeBobController() {
    dobController.dispose();
  }

  ///change cover picture on tap
  ///
  pickCoverPicture() {
    localPoliticianModel.value = AddPoliticianMD();
    Util.editProfilePicture(AppTexts.editCoverPicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false)
          .then((value) async {
        if (value != null) {
          localPoliticianModel.value.coverPhoto =
              await Util().cropImage(value[0], true, false);
          if (localPoliticianModel.value.coverPhoto != null &&
              localPoliticianModel.value.coverPhoto!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(localPoliticianModel.value,
                fromProfile: true);
          }

          //localPoliticianModel.value.coverPhoto = File(value[0].path);
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false)
          .then((value) async {
        if (value != null) {
          localPoliticianModel.value.coverPhoto =
              await Util().cropImage(value[0], true, false);
          if (localPoliticianModel.value.coverPhoto != null &&
              localPoliticianModel.value.coverPhoto!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(localPoliticianModel.value,
                fromProfile: true);
          }
          //
          // localPoliticianModel.value.coverPhoto = File(value[0].path);
          // uploadProfileAndBannerImagesRequest(localPoliticianModel.value,
          //     fromProfile: true);
        }
        Get.back();
        return null;
      });
    }, removeOnTap: () {
      Get.back();
      Get.put(CommonApiController());
      Get.find<CommonApiController>().removePagesProfileOrBannerImagesRequest(
          currentPoliticianId.value, 0, 1, PageTypeEnums.Politician);
    });
  }

  ///change profile picture on tap
  ///
  pickProfilePicture() {
    localPoliticianModel.value = AddPoliticianMD();
    Util.editProfilePicture(AppTexts.editCoverPicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false)
          .then((value) async {
        if (value != null) {
          localPoliticianModel.value.profilePhoto =
              await Util().cropImage(value[0], false, true);
          if (localPoliticianModel.value.profilePhoto != null &&
              localPoliticianModel.value.profilePhoto!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(localPoliticianModel.value,
                fromProfile: true);
          }
          //
          // localPoliticianModel.value.profilePhoto = File(value[0].path);
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false)
          .then((value) async {
        if (value != null) {
          localPoliticianModel.value.profilePhoto =
              await Util().cropImage(value[0], false, true);
          if (localPoliticianModel.value.profilePhoto != null &&
              localPoliticianModel.value.profilePhoto!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(localPoliticianModel.value,
                fromProfile: true);
          }

          //localPoliticianModel.value.profilePhoto = File(value[0].path);
        }
        Get.back();
        return null;
      });
    }, removeOnTap: () {
      Get.back();
      Get.put(CommonApiController());
      Get.find<CommonApiController>().removePagesProfileOrBannerImagesRequest(
          currentPoliticianId.value, 1, 0, PageTypeEnums.Politician);
    });
  }

  ///update profile image of a politician
  ///
  addUpProfileImage(int userId, String profileImageUrl) {
    try {
      int? index =
          globalPoliticians?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalPoliticianModel? globalPoliticianModel =
            globalPoliticians![index];
        globalPoliticianModel.page ??= page.Page();
        globalPoliticianModel.page?.profileImage = profileImageUrl;
        globalPoliticians?.removeAt(index);
        globalPoliticians?.insert(index, globalPoliticianModel);
      }
    } catch (e) {
      log("Exception in adding profile image to listing index ${e.toString()}");
    }
    update();
  }

  ///remove profile image of politician from listing
  ///
  removeProfileImage(int userId) {
    try {
      int? index =
          globalPoliticians?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalPoliticianModel? globalPoliticianModel =
            globalPoliticians![index];
        globalPoliticianModel.page ??= page.Page();
        globalPoliticianModel.page?.profileImage = null;
        globalPoliticians?.removeAt(index);
        globalPoliticians?.insert(index, globalPoliticianModel);
      }
    } catch (e) {
      log("Exception in adding profile image to listing index ${e.toString()}");
    }
    update();
  }

  ///update banner image of a politician
  ///
  addUpBannerImage(int userId, String bannerImageUrl) {
    try {
      int? index =
          globalPoliticians?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalPoliticianModel? globalPoliticianModel =
            globalPoliticians![index];
        globalPoliticianModel.page ??= page.Page();
        globalPoliticianModel.page?.bannerImage = bannerImageUrl;
        globalPoliticians?.removeAt(index);
        globalPoliticians?.insert(index, globalPoliticianModel);
      }
    } catch (e) {
      log("Exception in adding banner image to listing index ${e.toString()}");
    }
    update();
  }

  ///remove banner image of a politician
  ///
  removeBannerImage(int userId) {
    try {
      int? index =
          globalPoliticians?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalPoliticianModel? globalPoliticianModel =
            globalPoliticians![index];
        globalPoliticianModel.page ??= page.Page();
        globalPoliticianModel.page?.bannerImage = null;
        globalPoliticians?.removeAt(index);
        globalPoliticians?.insert(index, globalPoliticianModel);
      }
    } catch (e) {
      log("Exception in adding banner image to listing index ${e.toString()}");
    }
    update();
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------POLITICIAN STATES ON TAPS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///follow button On tap
  ///
  followButtonOnTap() async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().followRequest(
            PageTypeEnums.Page.name,
            politicianDetail!.page!.id!,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      politicianDetail?.page?.isFollowed = true;
      politicianDetail?.page?.followersCount =
          politicianDetail?.page?.followersCount + 1;
      // getPoliticianDetailRequest(politicianDetail!.id!);
      if (Get.isRegistered<DiscoverSearchController>()) {
        DiscoverSearchController discoverSearchController =
            Get.find<DiscoverSearchController>();
        // discoverSearchController.followUnFollowEffectForOrganization(
        //   politicianDetail!.page!.id!,
        //   isGeneralSearch: discoverSearchController.isGeneralSearch.value,
        // );
        // discoverSearchController.followUnFollowEffectForPoliticalParty(
        //   politicianDetail!.page!.id!,
        //   isGeneralSearch: discoverSearchController.isGeneralSearch.value,
        // );
        // discoverSearchController.followUnFollowEffectForUsers(
        //   politicianDetail!.page!.id!,
        //   isGeneralSearch: discoverSearchController.isGeneralSearch.value,
        // );
        // discoverSearchController.followUnFollowEffectForVendor(
        //   politicianDetail!.page!.id!,
        //   isGeneralSearch: discoverSearchController.isGeneralSearch.value,
        // );
        if (politicianDetail?.page?.id == lastUnFollowedObject?.followableId) {
          followingPoliticians?.insert(0, lastUnFollowedObject!);
          if (Get.isRegistered<StatesController>()) {
            Get.find<StatesController>().followings ??= [];
            Get.find<StatesController>().followings?.add(lastUnFollowedObject!);
            Get.find<StatesController>().update();
          }
        } else {
          getFollowingPoliticiansListing(
              Get.find<UserController>().userModel.value.id!);
        }
        discoverSearchController.followUnFollowEffectForPolitician(
          politicianDetail!.page!.id!,
          isGeneralSearch: discoverSearchController.isGeneralSearch.value,
        );
      }
      if (Get.isRegistered<StatesController>()) {
        Get.find<StatesController>().followUnFollowEffectForFollowers(
          politicianDetail!.page!.id!,
        );
      }
      update();
    }
  }

  ///unfollow button On tap
  ///
  unfollowButtonOnTap({bool? fromFollowing = false, int? id}) async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().unfollowRequest(
            PageTypeEnums.Page.name,
            id ?? politicianDetail!.page!.id!,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      if (fromFollowing!) {
        followingPoliticians
            ?.removeWhere((element) => element.followableId == id);
      } else {
        int? index = followingPoliticians?.indexWhere(
            (element) => element.followableId == politicianDetail!.page!.id!);
        if (index != null && index != -1) {
          lastUnFollowedObject = followingPoliticians?[index];
        }
        followingPoliticians?.removeWhere(
            (element) => element.followableId == politicianDetail!.page!.id!);
        politicianDetail?.page?.isFollowed = false;
        politicianDetail?.page?.followersCount =
            politicianDetail?.page?.followersCount - 1;
      }
      update();
      if (Get.isRegistered<DiscoverSearchController>()) {
        DiscoverSearchController discoverSearchController =
            Get.find<DiscoverSearchController>();
        addBackToDiscoverOnUnFollow();
        discoverSearchController.followUnFollowEffectForPolitician(
            politicianDetail!.page!.id!,
            isGeneralSearch: discoverSearchController.isGeneralSearch.value,
            isUnfollow: true);
      }
      update();
    }
    if (Get.isRegistered<StatesController>()) {
      Get.find<StatesController>().followUnFollowEffectForFollowers(
        politicianDetail!.page!.id!,
      );
      Get.find<StatesController>().followUnFollowEffectForFollowings(
        politicianDetail!.page!.id!,
      );
    }
  }

  ///add profile back to discover on unfollow
  ///
  addBackToDiscoverOnUnFollow() {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    log("in add back model");
    try {
      if (politicianDetail != null) {
        log("in discover main model");
        DiscoverPolitician? discoverPolitician = DiscoverPolitician(
            politicianDetails: politicianDetail!,
            page: politicianDetail!.page!,
            followers: politicianDetail!.page!.followersCount ?? 0);
        log("politician: ${discoverPolitician.politicianDetails?.toJson()}");
        log("in discover main model");
        discoverSearchController.discoverMainModel?.suggestedPoliticians
            ?.add(discoverPolitician);
        if (discoverSearchController.searchController.text.isNotEmpty) {
          log("in discover search model");
          log(discoverSearchController.searchController.text);
          if (politicianDetail?.page?.displayName?.toLowerCase().contains(
                  discoverSearchController.searchController.text
                      .toLowerCase()) ??
              false) {
            log("in discover search model");
            discoverSearchController
                .discoverSearchModel?.suggestedPoliticians ??= [];
            discoverSearchController.discoverSearchModel?.suggestedPoliticians
                ?.add(discoverPolitician);
          }
        }
        if ((discoverSearchController.suggestedPoliticiansListing?.length ??
                0) <
            (discoverSearchController
                    .suggestedPoliticiansPagination.currentPage! *
                10)) {
          log("in discover see all model");
          discoverSearchController.suggestedPoliticiansListing
              ?.add(discoverPolitician);
        }
      }
    } catch (e) {
      log("exception in adding back to discover: ${e.toString()}");
    }
    discoverSearchController.update();
  }

  ///like button On tap
  ///
  likeButtonOnTap() async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().likeRequest(
            PageTypeEnums.Page.name,
            politicianDetail!.page!.id!,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      politicianDetail?.page?.isLiked = true;
      politicianDetail?.page?.likesCount =
          politicianDetail?.page?.likesCount + 1;
      update();
      update();
    }
  }

  ///like button On tap
  ///
  unlikeButtonOnTap() async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().unlikeRequest(
            PageTypeEnums.Page.name,
            politicianDetail!.page!.id!,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      politicianDetail?.page?.isLiked = false;
      politicianDetail?.page?.likesCount =
          politicianDetail?.page?.likesCount - 1;
      update();
    }
  }

  ///likes listing on tap
  ///
  likesOnTap() {
    Get.find<HomeController>().tabController.animateTo(3);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = politicianDetail!.page!.id!;
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Followers.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Followings.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Endorsements.name);
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [
        isPrivateView.value,
        politicianDetail?.page?.displayName ?? ""
      ],
    );
  }

  ///likes listing on tap
  ///
  endorsedOnTap() {
    Get.find<HomeController>().tabController.animateTo(2);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = politicianDetail!.page!.id!;
    if (isPrivateView.isTrue) {
      Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
          action: StatesEnums.Endorsed.name);
      Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
          action: StatesEnums.Likers.name);
      Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
          action: StatesEnums.Followers.name);
      Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
          action: StatesEnums.Followings.name);
      Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
          action: StatesEnums.Endorsements.name);
    } else {
      Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
          action: StatesEnums.Endorsements.name);
    }
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [
        isPrivateView.value,
        politicianDetail?.page?.displayName ?? ""
      ],
    );
  }

  ///followers Listing On tap
  ///
  followersOnTap() {
    Get.find<HomeController>().tabController.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = politicianDetail!.page!.id!;
    Get.find<StatesController>()
        .updatePageStatesTotalCount(politicianDetail!.page!);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Followers.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Volunteers.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Endorsements.name);
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [
        isPrivateView.value,
        politicianDetail?.page?.displayName ?? ""
      ],
    );
  }

  ///volunteers  Listing On tap
  ///
  volunteersOnTap() {
    Get.find<HomeController>().tabController.animateTo(4);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = politicianDetail!.page!.id!;
    Get.find<StatesController>()
        .updatePageStatesTotalCount(politicianDetail!.page!);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Followers.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Volunteers.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Endorsements.name);
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [
        isPrivateView.value,
        politicianDetail?.page?.displayName ?? ""
      ],
    );
  }

  ///followers Listing On tap
  ///
  endorsementsOnTap({bool? isPrivateView = false}) {
    Get.put(StatesController());
    if (isPrivateView!) {
      Get.find<HomeController>().tabController.animateTo(1);
    }
    Get.find<StatesController>().currentId = politicianDetail!.page!.id!;
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Endorsements.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Followings.name);
    Get.find<StatesController>().getStatesListing(politicianDetail!.page!.id!,
        action: StatesEnums.Followers.name);
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [isPrivateView, politicianDetail?.page?.displayName ?? ""],
    );
  }

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//--------------------Data assignments to edit/update politician profile---------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///political experience data assignment to edit
  ///political experience
  ///
  dataAssignmentToEditUpdatePoliticalExperience(
      PoliticalExperienceModel politicalExperienceModel) {
    localPoliticalExperience.value = politicalExperienceModel;
    localPoliticalExperience.value.state = Get.find<AppConfigController>()
        .getStateObjectFromId(politicalExperienceModel.stateId);

    if (localPoliticalExperience.value.partyAffiliationId != null) {
      localPoliticalExperience.value.partyAffiliation =
          Get.find<AppConfigController>().getAffiliationObjectFromId(
              localPoliticalExperience.value.partyAffiliationId!);
    }
    localPoliticalExperience.value.positionName =
        politicalExperienceModel.position?.id;
    positionController.text =
        politicalExperienceModel.position?.positionName ?? "";
    localPoliticalExperience.value.typeOfElection =
        Get.find<AppConfigController>().getElectionTypeObjectFromId(
            politicalExperienceModel.electionTypeId!);
    Get.find<AppConfigController>()
        .getEndYearList(int.parse(localPoliticalExperience.value.startYear!));
    localPoliticianModel.value.isAddingPoliticalExperience = true;
    localPoliticalExperience.value.isUpdate = true;
    update();
  }

  ///professional experience data assignment to edit
  ///professional experience
  ///
  dataAssignmentToEditUpdateProfessionalExperience(
      ProfessionalExperienceModel professionalExperienceModel) {
    localProfessionalExperience.value = professionalExperienceModel;
    localProfessionalExperience.value.state = Get.find<AppConfigController>()
        .getStateObjectFromId(
            int.parse(localProfessionalExperience.value.stateId.toString()));
    Get.find<AppConfigController>().getEndYearList(
        int.parse(localProfessionalExperience.value.startYear!));
    localPoliticianModel.value.isAddingProfessionalExp = true;
    localProfessionalExperience.value.isUpdate = true;
    update();
  }

  ///verification document data assignment to edit
  ///verification data
  ///
  dataAssignmentToEditUpdateVerificationDocument(
      VerificationModel verificationModel) {
    try {
      localVerificationModel.value.documentType =
          verificationModel.documentType ??
              VerificationDocumentsEnums.passport_id.name;
      localVerificationModel.value.documentValue =
          verificationModel.documentValue;
      localVerificationModel.value.id = verificationModel.id;
      localVerificationModel.value.pageId = verificationModel.pageId;
      localVerificationModel.value.comment = verificationModel.comment;
      localVerificationModel.value.status = verificationModel.status;
      log("verification data => ${localVerificationModel.value.toJson()}");
    } catch (e) {
      log("exception in => ${e.toString()}");
    }
    update();
  }

  ///Volunteer experience data assignment to edit
  ///volunteer experience
  ///
  dataAssignmentToEditUpdateVolunteerExperience(
      VolunteerWorkExpModel volunteerExperienceModel) {
    localVolunteerExperienceModel.value = volunteerExperienceModel;
    localVolunteerExperienceModel.value.state = Get.find<AppConfigController>()
        .getStateObjectFromId(
            int.parse(volunteerExperienceModel.stateId.toString()));
    Get.find<AppConfigController>().getEndYearList(
        int.parse(localVolunteerExperienceModel.value.startYear!));
    localPoliticianModel.value.isAddingVolunteerExp = true;
    localVolunteerExperienceModel.value.isUpdate = true;
    update();
  }

  ///Educational record data assignment to edit
  ///educational record
  ///
  dataAssignmentToEditUpdateEducationalRecord(EducationModel educationModel) {
    localEducationModel.value = educationModel;
    localEducationModel.value.state = Get.find<AppConfigController>()
        .getStateObjectFromId(int.parse(educationModel.stateId.toString()));
    Get.find<AppConfigController>()
        .getEndYearList(int.parse(localEducationModel.value.startYear!));
    localPoliticianModel.value.isAddingEducation = true;
    localEducationModel.value.isUpdate = true;
    update();
  }

  ///Politician names data assignment to update the names info
  ///
  dataAssignmentToEditUpdateNames(GlobalPoliticianModel globalPoliticianModel) {
    try {
      localPoliticianModel.value = AddPoliticianMD();
      localPoliticianModel.value.politicianNames = PoliticianNameMD();
      localPoliticianModel.value.politicianNames?.prefix =
          globalPoliticianModel.prefix;
      localPoliticianModel.value.politicianNames?.firstName =
          globalPoliticianModel.firstName;
      localPoliticianModel.value.politicianNames?.middleName =
          globalPoliticianModel.middleName;
      localPoliticianModel.value.politicianNames?.lastName =
          globalPoliticianModel.lastName;
      localPoliticianModel.value.politicianNames?.suffix =
          globalPoliticianModel.suffix;
      localPoliticianModel.value.politicianNames?.isUpdate = true;
    } catch (e) {
      log(e.toString());
    }
    update();
  }

  ///Politician official ifno data assignment to update the official info
  ///
  dataAssignmentToEditUpdateOfficialInfo(
      GlobalPoliticianModel globalPoliticianModel) {
    try {
      localPoliticianModel.value = AddPoliticianMD();
      localPoliticianModel.value.officialInfo = OfficialInfoModel();
      localPoliticianModel.value.officialInfo?.about =
          globalPoliticianModel.page?.about;
      localPoliticianModel.value.officialInfo?.email =
          (globalPoliticianModel.page?.email?.isNotEmpty ?? false)
              ? globalPoliticianModel.page?.email![0]
              : null;
      localPoliticianModel.value.officialInfo?.phoneNumber =
          (globalPoliticianModel.page?.phoneNumber?.isNotEmpty ?? false)
              ? globalPoliticianModel.page?.phoneNumber![0]
              : null;
      localPoliticianModel.value.officialInfo?.dateOfBirth =
          globalPoliticianModel.dob;
      dobController.text = globalPoliticianModel.dob ?? "";
      localPoliticianModel.value.officialInfo?.streetAddress =
          globalPoliticianModel.page?.address;
      localPoliticianModel.value.officialInfo?.gender =
          globalPoliticianModel.gender;
      localPoliticianModel.value.officialInfo?.officialWebsite =
          globalPoliticianModel.page?.websiteLink;
      localPoliticianModel.value.officialInfo?.facebookLink =
          globalPoliticianModel.page?.facebookLink;
      localPoliticianModel.value.officialInfo?.linkedinLink =
          globalPoliticianModel.page?.linkedInLink;
      localPoliticianModel.value.officialInfo?.twitterLink =
          globalPoliticianModel.page?.twitterLink;
      localPoliticianModel.value.officialInfo?.youtubeLink =
          globalPoliticianModel.page?.youtubeLink;
      localPoliticianModel.value.officialInfo?.isUpdate = true;
    } catch (e) {
      log(e.toString());
    }
    update();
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
      currentPageId.value = generalResponseModel.data['page']['id'];
      localPoliticianModel.value.politicianNames = PoliticianNameMD();
      dobController.clear();
      GlobalPoliticianModel? globalPoliticianModel =
          GlobalPoliticianModel.fromJson(generalResponseModel.data);
      globalPoliticianModel.page ??= page.Page();
      globalPoliticianModel.page?.address =
          addPoliticianMD.officialInfo?.streetAddress;
      localPoliticianModel.value.is18YearsOld = false;
      localPoliticianModel.value.isAmericanCitizen = false;
      globalPoliticians ??= [];
      globalPoliticians!.insert(0, globalPoliticianModel);
      localPoliticianModel.value.officialInfo = OfficialInfoModel();
      Util.dismiss();
      updateStep(currentStep.value + 1);
      update();
    } else if (generalResponseModel?.status?.success == false &&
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
  getPoliticiansListingRequest({bool updatePage = false}) async {
    try {
      if (updatePage == true &&
          myPoliticiansListingPagination.currentPage! <
              myPoliticiansListingPagination.lastPage!) {
        myPoliticiansListingPagination.currentPage =
            myPoliticiansListingPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await politicianRepository.getPoliticiansRepo(
              queryParams: ApiHelper.getQueryParamsWithCustomPage(
                  myPoliticiansListingPagination.currentPage!,
                  perPage: 15));
      if (generalResponseModel?.status?.success == true) {
        if (myPoliticiansListingPagination.currentPage == 1) {
          globalPoliticians = List<GlobalPoliticianModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalPoliticianModel.fromJson(e))).toList();
        } else {
          globalPoliticians ??= [];
          globalPoliticians!.addAll(List<GlobalPoliticianModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalPoliticianModel.fromJson(e))).toList());
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          myPoliticiansListingPagination =
              generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get my politicians => ${e.toString()}");
    }
    globalPoliticians ??= [];
    update();
  }

  ///get politician detail
  ///
  getPoliticianDetailRequest(int id, {bool? isPrivate = false}) async {
    currentPositionStatus.value = PoliticalExperienceModel();
    update();
    try {
      GeneralResponseModel? generalResponseModel =
          await politicianRepository.getPoliticianDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        politicianDetail =
            GlobalPoliticianModel.fromJson(generalResponseModel?.data ?? {});
        if (isPrivate!) {
          myProfileDetails =
              GlobalPoliticianModel.fromJson(generalResponseModel?.data ?? {});
        }
        update();
        getPoliticalExperienceFromList();
        currentPageId.value = politicianDetail!.page!.id!;
        currentPoliticianId.value = politicianDetail!.id!;

        getPoliticiansTimelineListing(politicianDetail!.page!.id!,
            isPrivate: isPrivate);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        politicianDetail = GlobalPoliticianModel();
        Util.showToast(
            generalResponseModel?.status?.message ?? "Here is an error");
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

  ///get timeline listing
  ///
  getPoliticiansTimelineListing(int id,
      {bool? updatePage = false, isPrivate = false}) async {
    GeneralResponseModel? generalResponseModel = await CommonApiController()
        .getTimelineRequestForAllTypeOfPages(id,
            updatePage: updatePage,
            pageNumber: updatePage! ? timelinePagination!.currentPage : 1,
            isPublic: isPrivate == true ? 0 : 1);
    if (generalResponseModel != null) {
      if (generalResponseModel.data != null) {
        if (updatePage) {
          timelineListing ??= [];
          timelineListing!.addAll(List<GlobalTimelineModel>.from(
                  generalResponseModel.data
                      .map((element) => GlobalTimelineModel.fromJson(element)))
              .toList());
          if (isPrivate!) {
            myTimelineListing ??= [];
            myTimelineListing!.addAll(List<GlobalTimelineModel>.from(
                    generalResponseModel.data.map(
                        (element) => GlobalTimelineModel.fromJson(element)))
                .toList());
          }
        } else {
          timelineListing = List<GlobalTimelineModel>.from(generalResponseModel
                  .data
                  .map((element) => GlobalTimelineModel.fromJson(element)))
              .toList();
          if (isPrivate!) {
            myTimelineListing = List<GlobalTimelineModel>.from(
                    generalResponseModel.data.map(
                        (element) => GlobalTimelineModel.fromJson(element)))
                .toList();
          }
        }
        if (isPrivate!) {
          myTimelinePagination = generalResponseModel.globalPaginationModel;
        }
        timelinePagination = generalResponseModel.globalPaginationModel;
      }
      timelineListing ??= [];
      myTimelineListing ??= [];
      update();
    }
  }

  ///add professional experience
  ///
  addProfessionalExperienceRequest(
      ProfessionalExperienceModel professionalExperienceModel,
      {bool? isUpdate}) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await politicianRepository
          .addProfessionalExperienceRepo(professionalExperienceModel,
              isUpdate: isUpdate);
      log('general response model => ${generalResponseModel?.toJson()}');
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        localPoliticianModel.value.isAddingProfessionalExp = false;
        localPoliticianModel.value.professionalExperiences ??= [];
        if (isUpdate!) {
          localPoliticianModel.value.professionalExperiences?.removeWhere(
              (element) =>
                  element.id ==
                  ProfessionalExperienceModel.fromJson(
                          generalResponseModel.data)
                      .id);
        }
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
  addEducationRequest(EducationModel educationModel,
      {bool? isUpdate = false}) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await politicianRepository
          .addEducationalAchievementsRepo(educationModel, isUpdate: isUpdate);
      if (generalResponseModel?.status?.success == true) {
        localPoliticianModel.value.isAddingEducation = false;
        localPoliticianModel.value.educations ??= [];
        if (isUpdate!) {
          localPoliticianModel.value.educations?.removeWhere((element) =>
              element.id ==
              EducationModel.fromJson(generalResponseModel?.data).id);
        }
        localPoliticianModel.value.educations
            ?.add(EducationModel.fromJson(generalResponseModel?.data));
        localEducationModel.value = EducationModel();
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
  addVolunteerDetailRequest(VolunteerWorkExpModel volunteerWorkExpModel,
      {bool? isUpdate = false}) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await politicianRepository
          .addVolunteerDetailRepo(volunteerWorkExpModel, isUpdate: isUpdate);
      if (generalResponseModel?.status?.success == true) {
        localPoliticianModel.value.isAddingVolunteerExp = false;
        localVolunteerExperienceModel.value = VolunteerWorkExpModel();
        localPoliticianModel.value.volunteerWorks ??= [];
        if (isUpdate!) {
          localPoliticianModel.value.volunteerWorks?.removeWhere((element) =>
              element.id ==
              VolunteerWorkExpModel.fromJson(generalResponseModel?.data).id);
        }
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
      PoliticalExperienceModel politicalExperienceModel,
      {bool? isUpdate = false}) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await politicianRepository
          .addPoliticalExperienceRepo(politicalExperienceModel,
              isUpdate: isUpdate);
      if (generalResponseModel?.status?.success == true) {
        localPoliticianModel.value.isAddingPoliticalExperience = false;
        localPoliticalExperience.value = PoliticalExperienceModel();
        localPoliticianModel.value.politicalExperiences ??= [];
        if (isUpdate!) {
          localPoliticianModel.value.politicalExperiences?.removeWhere(
              (element) =>
                  element.id ==
                  PoliticalExperienceModel.fromJson(generalResponseModel?.data)
                      .id);
        }
        positionController.clear();
        localPoliticianModel.value.politicalExperiences?.add(
            PoliticalExperienceModel.fromJson(generalResponseModel?.data));
        getPoliticalExperienceFromList();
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

  ///API request to announce candidacy
  ///
  announceCandidacyRequest(AnnounceCandidacyModel announceCandidacyModel,
      {bool? fromProfile = false}) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await politicianRepository
          .announceCandidacyRepo(announceCandidacyModel);
      if (generalResponseModel?.status?.success == true) {
        localAnnounceCandidacy.value = AnnounceCandidacyModel();
        await getPoliticianDetailRequest(currentPoliticianId.value);
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        if (fromProfile!) {
          Get.back();
        } else {
          updateStep(currentStep.value + 1);
        }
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
      log("exception in announce candidacy request => ${e.toString()}");
      Util.dismiss();
    }
    update();
  }

  ///upload politician profile and banner images function
  ///
  Future<GeneralResponseModel?> uploadProfileAndBannerImagesRequest(
      AddPoliticianMD addPoliticianMD,
      {String type = "Politician",
      bool? fromProfile = false}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .uploadProfileOrBannerImagesRepo(currentPoliticianId.value.toString(),
              addPoliticianMD.profilePhoto, addPoliticianMD.coverPhoto, type);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        if (generalResponseModel.data["profile_image_full_url"]
                ?.toString()
                .isNotEmpty ??
            false) {
          log("in profile updating");
          if (fromProfile!) {
            politicianDetail?.page?.profileImage = generalResponseModel
                .data["profile_image_full_url"]
                .toString()
                .replaceAll(ApiHelper().imagesBaseUrl, "");
            addUpProfileImage(
                generalResponseModel.data["user_id"],
                generalResponseModel.data["profile_image_full_url"]
                    .toString()
                    .replaceAll(ApiHelper().imagesBaseUrl, ""));
          } else {
            addUpProfileImage(
                generalResponseModel.data["user_id"],
                generalResponseModel.data["profile_image_full_url"]
                    .toString()
                    .replaceAll(ApiHelper().imagesBaseUrl, ""));
          }
        }
        if (generalResponseModel.data["banner_image_full_url"]
                ?.toString()
                .isNotEmpty ??
            false) {
          log("in banner updating");
          if (fromProfile!) {
            log("in from profile for banner");
            politicianDetail?.page?.bannerImage = generalResponseModel
                .data["banner_image_full_url"]
                .toString()
                .replaceAll(ApiHelper().imagesBaseUrl, "");
            addUpBannerImage(
                generalResponseModel.data["user_id"],
                generalResponseModel.data["banner_image_full_url"]
                    .toString()
                    .replaceAll(ApiHelper().imagesBaseUrl, ""));
          } else {
            addUpBannerImage(
                generalResponseModel.data["user_id"],
                generalResponseModel.data["banner_image_full_url"]
                    .toString()
                    .replaceAll(ApiHelper().imagesBaseUrl, ""));
          }
        }
        Util.dismiss();
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///function to route the user to endorsement screen
  ///with necessary data
  goToEndorsementRoute() {
    Get.put(StatesController());
    Get.find<StatesController>().localEndorsementSetter(
        politicianDetail!.page!.id!,
        politicianDetail?.page?.partyAffiliationId != null &&
                politicianDetail?.page?.partyAffiliationId != 0
            ? Get.find<AppConfigController>()
                .getPartyNameFromId(politicianDetail?.page?.partyAffiliationId)
            : "",
        politicianDetail!.page!.displayName!,
        politicianDetail!.page!.profileImage ?? "",
        getPoliticalExperienceFromList() ?? PoliticalExperienceModel());
  }

  ///function to route the user to become a volunteer screen
  ///with necessary data
  goToVolunteerRoute() {
    Get.put(StatesController());
    Get.find<StatesController>().localVolunteerSetter(
        politicianDetail!.id!,
        politicianDetail!.page!.id!,
        politicianDetail?.page?.partyAffiliationId != null &&
                politicianDetail?.page?.partyAffiliationId != 0
            ? Get.find<AppConfigController>()
                .getPartyNameFromId(politicianDetail?.page?.partyAffiliationId)
            : "",
        politicianDetail!.page!.displayName!,
        politicianDetail!.page!.profileImage ?? "",
        getPoliticalExperienceFromList() ?? PoliticalExperienceModel(),
        null);
    Get.toNamed(routeBecomeVolunteer);
  }

  ///function to route the user to become a volunteer screen
  ///with necessary data
  goToUpdateVolunteerDetails(GlobalVolunteerModel globalVolunteerModel) {
    Get.put(StatesController());
    Get.find<StatesController>().localVolunteerSetter(
        politicianDetail!.id!,
        politicianDetail!.page!.id!,
        politicianDetail?.page?.partyAffiliationId != null &&
                politicianDetail?.page?.partyAffiliationId != 0
            ? Get.find<AppConfigController>()
                .getPartyNameFromId(politicianDetail?.page?.partyAffiliationId)
            : "",
        politicianDetail!.page!.displayName!,
        politicianDetail!.page!.profileImage ?? "",
        getPoliticalExperienceFromList() ?? PoliticalExperienceModel(),
        globalVolunteerModel,
        isUpdate: true);
    Get.toNamed(routeBecomeVolunteer);
  }

  ///update politician personal info like middle name,
  ///prefix, or suffix api function
  ///
  Future<GeneralResponseModel?> updatePoliticianNamesRequest(
      AddPoliticianMD addPoliticianMD) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await politicianRepository.updatePoliticianNamesRepo(addPoliticianMD);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      localPoliticianModel.value.politicianNames = PoliticianNameMD();
      getPoliticianDetailRequest(currentPoliticianId.value);
      Util.dismiss();
      update();
      Get.back();
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///update politician official info like website name,
  ///about, or social links etc api
  ///
  Future<GeneralResponseModel?> updatePoliticianOfficialInfoRequest(
      AddPoliticianMD addPoliticianMD,
      {bool? fromProfile = false}) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel = await politicianRepository
        .updatePoliticianOfficialInfoRepo(addPoliticianMD);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      localPoliticianModel.value.verificationModel = VerificationModel(
          documentType: VerificationDocumentsEnums.passport_id.name);
      getPoliticianDetailRequest(currentPoliticianId.value);
      Util.dismiss();
      if (fromProfile!) {
        Get.back();
      } else {
        updateStep(currentStep.value + 1);
      }
      update();
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  /// add/update verification documents
  ///
  Future<GeneralResponseModel?> addUpdateVerificationDocumentsRequest(
      VerificationModel verificationModel,
      {bool? isUpdate = false}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .addUpdateVerificationDocumentsRepo(verificationModel,
              isUpdate: isUpdate);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        politicianDetail?.page?.pageDocument = verificationModel;
        localVerificationModel.value = VerificationModel();
        Util.dismiss();
        if (isUpdate!) {
          Get.back();
        } else {
          Get.toNamed(routeAddPoliticianRequestSubmitted);
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log("Exception in add/update verification documents => ${e.toString()}");
    }
    return null;
  }

  ///delete any experience of politician
  ///
  deleteExperiencesRequest(String type, int id) async {
    Util.showLoading(AppTexts.pleaseWait);
    Uri? uri;
    if (type.toLowerCase() == "political") {
      uri = Uri.parse(
          "${ApiHelper().getApiUrls()[ApiHelper().deletePoliticalExperience]}$id");
    } else if (type.toLowerCase() == "professional") {
      uri = Uri.parse(
          "${ApiHelper().getApiUrls()[ApiHelper().deleteProfessionalExperience]}$id");
    } else if (type.toLowerCase() == "volunteer") {
      uri = Uri.parse(
          "${ApiHelper().getApiUrls()[ApiHelper().deleteVolunteerExperience]}$id");
    } else {
      uri = Uri.parse(
          "${ApiHelper().getApiUrls()[ApiHelper().deleteEducationDetail]}$id");
    }
    try {
      GeneralResponseModel? generalResponseModel =
          await politicianRepository.deleteExperiencesRepo(uri);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        removeDeletedExperienceFromRepo(type, id);
        Util.dismiss();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log("Exception in add/update verification documents => ${e.toString()}");
    }
    return null;
  }

  ///remove deleted experience from repo
  ///
  removeDeletedExperienceFromRepo(String type, int id) {
    try {
      if (type.toLowerCase() == "political") {
        localPoliticianModel.value.politicalExperiences
            ?.removeWhere((element) => element.id == id);
      } else if (type.toLowerCase() == "professional") {
        localPoliticianModel.value.professionalExperiences
            ?.removeWhere((element) => element.id == id);
      } else if (type.toLowerCase() == "volunteer") {
        localPoliticianModel.value.volunteerWorks
            ?.removeWhere((element) => element.id == id);
      } else {
        localPoliticianModel.value.educations
            ?.removeWhere((element) => element.id == id);
      }
    } catch (e) {
      log("Exception in remove experiences => ${e.toString()}");
    }
    update();
  }

  ///remove candidacy details request
  ///
  deletedCandidacyDetailsRequest(int id) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await politicianRepository.deleteCandidacyDetails(id);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        politicianDetail?.candidacyDetails = null;
        Util.dismiss();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      Util.dismiss();
      log("Exception in delete candidacy details => ${e.toString()}");
    }
  }

  ///delete page request
  ///
  deletedPageRequest(int id, String type) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().deletePageRepo(id, type);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(
            "${politicianDetail!.page!.displayName!} ${AppTexts.pageDeleted}");
        Util.dismiss();
        Future.delayed(const Duration(seconds: 1), () {
          Get.back();
          Get.back();
        });
        globalPoliticians!.removeWhere((element) => element.id == id);
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      Util.dismiss();
      log("Exception in delete page request => ${e.toString()}");
    }
  }

  ///get following politicians listing
  ///
  getFollowingPoliticiansListing(int id,
      {String? type, bool? updatePage = false}) async {
    int currentPage = 1;
    if (updatePage!) {
      currentPage = followingPoliticiansPagination.currentPage! + 1;
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getStatesListingRepoFunction(ApiHelper()
              .getCustomStatesListingParams(
                  action: StatesEnums.Followings.name,
                  type: PageTypeEnums.User.name,
                  actionType: PageTypeEnums.Politician.name,
                  id: id,
                  page: currentPage,
                  perPage: 15));
      update();
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          followingPoliticians ??= [];
          followingPoliticians?.addAll(
              List<Following>.from(generalResponseModel?.data)
                  .map((e) => Following.fromJson(e))
                  .toList());
        } else {
          followingPoliticians = List<Following>.from(
                  generalResponseModel?.data.map((e) => Following.fromJson(e)))
              .toList();
        }
        followingPoliticiansPagination =
            generalResponseModel?.globalPaginationModel ??
                GlobalPaginationModel();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get following politicians => ${e.toString()}");
    }
    followingPoliticians ??= [];
  }
}
