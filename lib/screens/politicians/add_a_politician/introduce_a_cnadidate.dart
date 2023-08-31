import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class IntroduceACandidate extends StatelessWidget {
  final bool? showAppBar;

  const IntroduceACandidate({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
                centerTitle: false,
                title: showAppBar == true
                    ? politicianController.politicianDetail?.page?.displayName
                    : null)
            : null,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppTexts.candidateDetails,
                            style: AppTextStyle.headingsH5
                                .copyWith(fontSize: 24.sp, height: 1.6),
                          ),
                          Text(
                            AppTexts.candidateDetailsDescription,
                            style: AppTextStyle.bodyNormalRegular.copyWith(
                                fontSize: 16.sp,
                                height: 1.4,
                                color: AppColors.generalSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Container(
                  padding: EdgeInsets.all(16.h),
                  decoration: BoxDecoration(
                    color: AppColors.primary100,
                    borderRadius: BorderRadius.circular(kBorderRadius8),
                  ),
                  child: Form(
                    key: politicianController.politicianOfficialKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CommonDropdownFormField(
                          value: politicianController
                              .localAnnounceCandidacy.value.electionYear,
                          label: AppTexts.yearOfElection,
                          isRequired: true,
                          hintText: Text(
                            AppTexts.yearOfElection,
                            style: AppTextStyle.bodyNormalRegular.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.generalPlaceHolder),
                          ),
                          items: Get.find<AppConfigController>()
                              .getFutureYearsStartingFromCurrentYear()
                              .map((String item) => DropdownMenuItem<String>(
                                    value: item,
                                    child: Text(
                                      item,
                                      style: AppTextStyle.bodyNormalRegular,
                                      // overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            return simpleValidator(value, null);
                          },
                          onChanged: (dynamic value) {
                            politicianController.localAnnounceCandidacy.value
                                .electionYear = value;
                            return null;
                          },
                          onSaved: (value) {
                            politicianController.localAnnounceCandidacy.value
                                .electionYear = value;
                            return null;
                          },
                        ),
                        WidgetSpacer(
                          height: 16.h,
                        ),

                        ///type of elections dropdown
                        CommonDropdownFormField(
                          label: AppTexts.typeOfElections,
                          value: politicianController
                              .localAnnounceCandidacy.value.electionType,
                          isRequired: true,
                          hintText: Text(
                            AppTexts.typeOfElections,
                            style: AppTextStyle.bodyNormalRegular.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.generalPlaceHolder),
                          ),
                          items: Get.find<AppConfigController>()
                              .electionTypes
                              .map((GlobalPartyLevelModel item) =>
                                  DropdownMenuItem<GlobalPartyLevelModel>(
                                    value: item,
                                    child: Text(
                                      item.name ?? '',
                                      style: AppTextStyle.bodyNormalRegular,
                                      // overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            return simpleValidator(value?.name, null);
                          },
                          onChanged: (dynamic value) {
                            politicianController.localAnnounceCandidacy.value
                                .electionType = value;
                            politicianController.update();
                            return null;
                          },
                          onSaved: (value) {
                            politicianController.localAnnounceCandidacy.value
                                .electionType = value;
                            return null;
                          },
                        ),
                        WidgetSpacer(
                          height: 16.h,
                        ),

                        ///state dropdown
                        CommonDropdownFormField(
                          label: AppTexts.state,
                          value: politicianController
                              .localAnnounceCandidacy.value.state,
                          isRequired: true,
                          hintText: Text(
                            AppTexts.state,
                            style: AppTextStyle.bodyNormalRegular.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.generalPlaceHolder),
                          ),
                          items: Get.find<AppConfigController>()
                              .states
                              .map((GlobalStateModel item) =>
                                  DropdownMenuItem<GlobalStateModel>(
                                    value: item,
                                    child: Text(
                                      item.state ?? "",
                                      style: AppTextStyle.bodyNormalRegular,
                                      // overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            return simpleValidator(value?.state, null);
                          },
                          onChanged: (dynamic value) {
                            politicianController
                                .localAnnounceCandidacy.value.state = value;
                            politicianController
                                .localAnnounceCandidacy.value.county = null;
                            politicianController.update();
                            return null;
                          },
                          onSaved: (value) {
                            politicianController
                                .localAnnounceCandidacy.value.state = value;
                            politicianController.update();
                            return null;
                          },
                        ),
                        WidgetSpacer(
                          height: 16.h,
                        ),

                        ///county dropdown
                        CommonDropdownFormField(
                          label: AppTexts.countyName,
                          value: politicianController
                              .localAnnounceCandidacy.value.county,
                          isRequired: true,
                          hintText: Text(
                            AppTexts.countyName,
                            style: AppTextStyle.bodyNormalRegular.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.generalPlaceHolder),
                          ),
                          items: (politicianController.localAnnounceCandidacy
                                      .value.state?.stateCounties ??
                                  [])
                              .map((GlobalCountyModel item) =>
                                  DropdownMenuItem<GlobalCountyModel>(
                                    value: item,
                                    child: Text(
                                      item.countyName ?? "",
                                      style: AppTextStyle.bodyNormalRegular,
                                      // overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            return simpleValidator(value?.countyName, null);
                          },
                          onChanged: (dynamic value) {
                            politicianController
                                .localAnnounceCandidacy.value.county = value;
                            politicianController.update();
                            return null;
                          },
                          onSaved: (value) {
                            politicianController
                                .localAnnounceCandidacy.value.county = value;
                            politicianController.update();
                            return null;
                          },
                        ),
                        WidgetSpacer(
                          height: 16.h,
                        ),

                        ///position name text field
                        CommonDropdownFormField(
                          label: AppTexts.position,
                          value: politicianController
                              .localAnnounceCandidacy.value.position,
                          isRequired: true,
                          hintText: Text(
                            AppTexts.countyName,
                            style: AppTextStyle.bodyNormalRegular.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.generalPlaceHolder),
                          ),
                          items: Get.find<AppConfigController>()
                              .positions
                              .map((GlobalPartyLevelModel item) =>
                                  DropdownMenuItem<GlobalPartyLevelModel>(
                                    value: item,
                                    child: Text(
                                      item.name ?? "",
                                      style: AppTextStyle.bodyNormalRegular,
                                      // overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            return simpleValidator(value?.name, null);
                          },
                          onChanged: (dynamic value) {
                            politicianController
                                .localAnnounceCandidacy.value.position = value;
                            politicianController.update();
                            return null;
                          },
                          onSaved: (value) {
                            politicianController
                                .localAnnounceCandidacy.value.position = value;
                            politicianController.update();
                            return null;
                          },
                        ),

                        WidgetSpacer(
                          height: 16.h,
                        ),

                        ///party affiliation dropdown
                        CommonDropdownFormField(
                          value: politicianController
                              .localPoliticalExperience.value.partyAffiliation,
                          label: AppTexts.partyAffiliation,
                          isRequired: true,
                          hintText: Text(
                            AppTexts.partyAffiliation,
                            style: AppTextStyle.bodyNormalRegular.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.generalPlaceHolder),
                          ),
                          items: Get.find<AppConfigController>()
                              .partyAffiliations
                              .map((GlobalPartyLevelModel item) =>
                                  DropdownMenuItem<GlobalPartyLevelModel>(
                                    value: item,
                                    child: Text(
                                      item.name ?? "",
                                      style: AppTextStyle.bodyNormalRegular,
                                      // overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            return simpleValidator(value?.name, null);
                          },
                          onChanged: (dynamic value) {
                            politicianController.localAnnounceCandidacy.value
                                .partyAffiliation = value;
                            politicianController.update();
                            return null;
                          },
                          onSaved: (value) {
                            politicianController.localAnnounceCandidacy.value
                                .partyAffiliation = value;
                            politicianController.update();
                            return null;
                          },
                        ),

                        WidgetSpacer(
                          height: 24.h,
                        ),
                        SizedBox(
                          width: double.infinity,
                          height: 47.h,
                          child: MainButton(
                              onTap: () {
                                if (politicianController
                                    .validateAnnounceCandidacyForm()) {
                                  politicianController
                                          .localAnnounceCandidacy.value.userId =
                                      politicianController
                                          .currentPoliticianId.value;
                                  politicianController.announceCandidacyRequest(
                                      politicianController
                                          .localAnnounceCandidacy.value);
                                } else {
                                  Util.showErrorSnackBar(
                                      "Candidacy form contains validation issues");
                                }
                              },
                              isActive: politicianController
                                  .checkAnnounceCandidacyFormButtonState(),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20.w, vertical: 8.5.h),
                              title: AppTexts.announceCandidacy),
                        ),
                      ],
                    ),
                  ),
                ),
                WidgetSpacer(
                  height: 40.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
