import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/add_politician/verification_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/divider/common_divider_light_color.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/admin_list_item.dart';
import 'package:select_elect/screens/politicians/components/edit_profile_of_list_item.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class EditPoliticianProfile extends StatelessWidget {
  const EditPoliticianProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                    color: AppColors.primary100,
                    borderRadius: BorderRadius.circular(8.r)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppTexts.pagePrivacyPublic,
                          style: AppTextStyle.bodyNormalBold,
                        ),
                        Text(
                          AppTexts.turnOffToMakeYourPagePrivate,
                          style: AppTextStyle.bodySmallRegular
                              .copyWith(color: AppColors.generalSecondary),
                        ),
                      ],
                    ),
                    CupertinoSwitch(
                      value: politicianController.isProfilePublic.value,
                      onChanged: (val) {
                        politicianController.updateProfilePrivacy(
                            !politicianController.isProfilePublic.value);
                      },
                      activeColor: AppColors.primary,
                      thumbColor: Colors.white,
                      trackColor: AppColors.background,
                    ),
                  ],
                ),
              ),
              WidgetSpacer(
                height: 18.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppTexts.admins,
                    style: AppTextStyle.headingH6,
                  ),
                  MainButtonWithIcon(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    title: AppTexts.addAdmin,
                    textColor: AppColors.primary,
                    iconPath: AppAssets.addPrimary,
                    iconColor: AppColors.primary,
                    isBefore: true,
                    color: Colors.transparent,
                    onTap: () {
                      Util.addNewAdmin();
                    },
                    isActive: true,
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  )
                ],
              ),
              WidgetSpacer(
                height: 12.h,
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: 1,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return AdminListItem(
                    showIcon: true,
                    showBorder: true,
                    name:
                        "${Get.find<UserController>().userModel.value.firstName!} ${Get.find<UserController>().userModel.value.lastName!} (You)",
                    imageUrl: Get.find<UserController>()
                            .userModel
                            .value
                            .profileImage ??
                        "",
                    onTap: () {
                      if (index == adminName.length - 1) {
                        Util().deleteAdmin();
                      } else if (index == adminName.length - 2) {
                        Util().deleteAdmin();
                      } else {
                        Util().deleteOwner();
                      }
                    },
                    secondText: "Owner",
                  );
                },
              ),
              const CommonDividerLightColor(),
              Text(
                "${AppTexts.editDetailsOf} ${politicianController.politicianDetail?.firstName} ${politicianController.politicianDetail?.lastName}",
                style: AppTextStyle.headingH6,
              ),
              EditProfileOfListItem(
                heading: AppTexts.politicianName,
                items: AppTexts.prefixFirstLastMiddle,
                onTap: () {
                  politicianController.dataAssignmentToEditUpdateNames(
                      politicianController.politicianDetail!);
                  Get.toNamed(routePoliticianName, arguments: true);
                },
              ),
              EditProfileOfListItem(
                heading: AppTexts.officialInformation,
                items: AppTexts.aboutEmailPhoneLink,
                onTap: () {
                  politicianController.dataAssignmentToEditUpdateOfficialInfo(
                      politicianController.politicianDetail!);
                  Get.toNamed(routePoliticianOfficialInfo, arguments: true);
                },
              ),
              EditProfileOfListItem(
                heading: AppTexts.positionOnIssues,
                items: AppTexts.yourStanceOnDifferentPoliticalIssue,
                onTap: () {
                  Get.find<CommonApiController>().updateIssuesFunction(
                      politicianController
                              .politicianDetail?.page?.positionOnIssues ??
                          [],
                      PageTypeEnums.Politician,
                      politicianController.politicianDetail!.page!.id!);
                  Get.toNamed(routePoliticianPositionIssues);
                },
              ),
              EditProfileOfListItem(
                heading: AppTexts.politicalExperience,
                items: AppTexts.youRanOnRunningElection,
                onTap: () {
                  Get.find<AppConfigController>().getPositionsRequest(
                      null, null, null, null, null,
                      withTree: null);
                  politicianController
                          .localPoliticianModel.value.politicalExperiences =
                      politicianController
                          .politicianDetail?.politicalExperiences;
                  politicianController.localPoliticalExperience.value =
                      PoliticalExperienceModel();
                  politicianController.positionController.clear();
                  politicianController.update();
                  Get.toNamed(routePoliticianExperience, arguments: true);
                },
              ),
              EditProfileOfListItem(
                heading: AppTexts.professionalExperience,
                items: AppTexts.whoDidyYouWorkFor,
                onTap: () {
                  politicianController
                          .localPoliticianModel.value.professionalExperiences =
                      politicianController
                          .politicianDetail?.professionalExperiences;
                  politicianController.update();
                  Get.toNamed(routePoliticianProfessionalExperience,
                      arguments: true);
                },
              ),
              EditProfileOfListItem(
                heading: AppTexts.volunteerWork,
                items: AppTexts.whichPartyCandidateYouWork,
                onTap: () {
                  politicianController
                          .localPoliticianModel.value.volunteerWorks =
                      politicianController.politicianDetail?.volunteerWorks;
                  politicianController.update();
                  Get.toNamed(routePoliticianVolunteerExperience,
                      arguments: true);
                },
              ),
              EditProfileOfListItem(
                heading: AppTexts.education,
                items: AppTexts.whereDidYouStudy,
                onTap: () {
                  politicianController.localPoliticianModel.value.educations =
                      politicianController.politicianDetail?.educations;
                  politicianController.update();
                  Get.toNamed(routePoliticianEducation, arguments: true);
                },
              ),
              if (politicianController.politicianDetail?.page?.isOfficial != 1)
                EditProfileOfListItem(
                  heading: AppTexts.verifyDocument,
                  items: AppTexts.makeYourPageOfficial,
                  onTap: () {
                    if (politicianController
                            .politicianDetail?.page?.pageDocument !=
                        null) {
                      politicianController
                          .dataAssignmentToEditUpdateVerificationDocument(
                              politicianController
                                  .politicianDetail!.page!.pageDocument!);
                    } else {
                      politicianController.localVerificationModel.value =
                          VerificationModel();
                    }
                    Get.toNamed(routeDocumentsVerificationScreen,
                        arguments: true);
                  },
                ),
              WidgetSpacer(
                height: 16.h,
              ),
              Material(
                color: Colors.white,
                child: InkWell(
                  onTap: () {
                    Util.deletePoliticianPage(
                      AppTexts.deletePoliticalPage,
                      (politicianController
                                  .politicianDetail?.page?.displayName ??
                              "") +
                          AppTexts.deletePoliticianPageWarning,
                      () {
                        Get.back();
                        politicianController.deletedPageRequest(
                            politicianController.politicianDetail!.id!,
                            PageTypeEnums.Politician.name);
                      },
                    );
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.delete,
                        color: AppColors.statesError500,
                      ),
                      WidgetSpacer(
                        width: 8.w,
                      ),
                      Text(
                        AppTexts.deletePoliticalPage,
                        style: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.statesError500),
                      )
                    ],
                  ),
                ),
              ),
              WidgetSpacer(
                height: 68.h,
              ),
            ],
          ),
        ),
      );
    });
  }
}
