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

class IntroduceCandidate extends StatelessWidget {
  final bool? showAppBar;

  const IntroduceCandidate({super.key, this.showAppBar = true});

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
                        GetBuilder<AppConfigController>(
                            builder: (appConfigController) {
                          return CommonDropdownFormField(
                            value: politicianController
                                .localAnnounceCandidacy.value.electionYear,
                            label: AppTexts.electionYear,
                            isRequired: true,
                            hintText: Text(
                              AppTexts.electionYear,
                              style: AppTextStyle.bodyNormalRegular.copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.generalPlaceHolder),
                            ),
                            items: appConfigController.positionsYears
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
                              politicianController
                                  .localAnnounceCandidacy.value.position = null;
                              appConfigController.positions = [];
                              appConfigController.update();
                              politicianController.localAnnounceCandidacy.value
                                  .positionLevel = null;
                              politicianController
                                  .localAnnounceCandidacy.value.state = null;
                              politicianController
                                  .localAnnounceCandidacy.value.county = null;
                              politicianController.update();
                              appConfigController.getPositionsRequest(
                                  null, null, null, null, value.toString(),
                                  withTree: null);
                              return null;
                            },
                            onSaved: (value) {
                              politicianController.localAnnounceCandidacy.value
                                  .electionYear = value;
                              return null;
                            },
                          );
                        }),
                        WidgetSpacer(
                          height: 16.h,
                        ),

                        ///type of elections dropdown
                        CommonDropdownFormField(
                          label: AppTexts.positionLevel,
                          value: politicianController
                              .localAnnounceCandidacy.value.positionLevel,
                          isRequired: true,
                          hintText: Text(
                            AppTexts.positionLevel,
                            style: AppTextStyle.bodyNormalRegular.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.generalPlaceHolder),
                          ),
                          items: Get.find<AppConfigController>()
                              .levels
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
                                .positionLevel = value;
                            politicianController
                                .localAnnounceCandidacy.value.position = null;
                            Get.find<AppConfigController>().positions = [];
                            Get.find<AppConfigController>().update();
                            politicianController
                                .localAnnounceCandidacy.value.state = null;
                            politicianController
                                .localAnnounceCandidacy.value.county = null;
                            Get.find<AppConfigController>().getPositionsRequest(
                                value?.id,
                                null,
                                null,
                                null,
                                politicianController
                                    .localAnnounceCandidacy.value.electionYear,
                                withTree: null);
                            politicianController.update();
                            return null;
                          },
                          onSaved: (value) {
                            politicianController.localAnnounceCandidacy.value
                                .positionLevel = value;
                            return null;
                          },
                        ),
                        WidgetSpacer(
                          height: 16.h,
                        ),

                        ///state dropdown
                        ///
                        if (politicianController.localAnnounceCandidacy.value
                                .positionLevel?.id !=
                            1)
                          Column(
                            children: [
                              GetBuilder<AppConfigController>(
                                  builder: (appConfigController) {
                                return CommonDropdownFormField(
                                  label: AppTexts.state,
                                  value: politicianController
                                      .localAnnounceCandidacy.value.state,
                                  isRequired: true,
                                  hintText: Text(
                                    AppTexts.state,
                                    style: AppTextStyle.bodyNormalRegular
                                        .copyWith(
                                            fontSize: 14.sp,
                                            color:
                                                AppColors.generalPlaceHolder),
                                  ),
                                  items: appConfigController.positionStates
                                      .map((GlobalStateModel item) =>
                                          DropdownMenuItem<GlobalStateModel>(
                                            value: item,
                                            child: Text(
                                              item.state ?? "",
                                              style: AppTextStyle
                                                  .bodyNormalRegular,
                                              // overflow: TextOverflow.ellipsis,
                                            ),
                                          ))
                                      .toList(),
                                  validator: (value) {
                                    if (politicianController
                                            .localAnnounceCandidacy
                                            .value
                                            .positionLevel
                                            ?.id !=
                                        1) {
                                      return simpleValidator(
                                          value?.state, null);
                                    } else {
                                      return null;
                                    }
                                  },
                                  onChanged: (dynamic value) {
                                    politicianController.localAnnounceCandidacy
                                        .value.state = value;
                                    politicianController.localAnnounceCandidacy
                                        .value.position = null;
                                    appConfigController.positions = [];
                                    appConfigController.update();
                                    appConfigController.getPositionsRequest(
                                        politicianController
                                            .localAnnounceCandidacy
                                            .value
                                            .positionLevel
                                            ?.id,
                                        value?.id,
                                        null,
                                        null,
                                        politicianController
                                            .localAnnounceCandidacy
                                            .value
                                            .electionYear,
                                        withTree: null);
                                    politicianController.localAnnounceCandidacy
                                        .value.county = null;
                                    politicianController.update();
                                    return null;
                                  },
                                  onSaved: (value) {
                                    politicianController.localAnnounceCandidacy
                                        .value.state = value;
                                    politicianController.update();
                                    return null;
                                  },
                                );
                              }),
                              WidgetSpacer(
                                height: 16.h,
                              ),
                            ],
                          ),

                        if (politicianController.localAnnounceCandidacy.value
                                .positionLevel?.id ==
                            3)

                          ///county dropdown
                          Column(
                            children: [
                              CommonDropdownFormField(
                                label: AppTexts.countyName,
                                value: politicianController
                                    .localAnnounceCandidacy.value.county,
                                isRequired: true,
                                hintText: Text(
                                  AppTexts.countyName,
                                  style: AppTextStyle.bodyNormalRegular
                                      .copyWith(
                                          fontSize: 14.sp,
                                          color: AppColors.generalPlaceHolder),
                                ),
                                items: (politicianController
                                            .localAnnounceCandidacy
                                            .value
                                            .state
                                            ?.stateCounties ??
                                        [])
                                    .map((GlobalCountyModel item) =>
                                        DropdownMenuItem<GlobalCountyModel>(
                                          value: item,
                                          child: Text(
                                            item.countyName ?? "",
                                            style:
                                                AppTextStyle.bodyNormalRegular,
                                            // overflow: TextOverflow.ellipsis,
                                          ),
                                        ))
                                    .toList(),
                                validator: (value) {
                                  if (politicianController
                                          .localAnnounceCandidacy
                                          .value
                                          .positionLevel
                                          ?.id ==
                                      3) {
                                    return simpleValidator(
                                        value?.countyName, null);
                                  } else {
                                    return null;
                                  }
                                },
                                onChanged: (dynamic value) {
                                  politicianController.localAnnounceCandidacy
                                      .value.county = value;
                                  politicianController.localAnnounceCandidacy
                                      .value.position = null;
                                  Get.find<AppConfigController>().positions =
                                      [];
                                  Get.find<AppConfigController>().update();
                                  Get.find<AppConfigController>()
                                      .getPositionsRequest(
                                          politicianController
                                              .localAnnounceCandidacy
                                              .value
                                              .positionLevel
                                              ?.id,
                                          politicianController
                                              .localAnnounceCandidacy
                                              .value
                                              .state
                                              ?.id,
                                          value.id,
                                          null,
                                          politicianController
                                              .localAnnounceCandidacy
                                              .value
                                              .electionYear,
                                          withTree: null);
                                  politicianController.update();
                                  return null;
                                },
                                onSaved: (value) {
                                  politicianController.localAnnounceCandidacy
                                      .value.county = value;
                                  politicianController.update();
                                  return null;
                                },
                              ),
                              WidgetSpacer(
                                height: 16.h,
                              ),
                            ],
                          ),

                        ///position name text field
                        GetBuilder<AppConfigController>(
                            builder: (appConfigController) {
                          return CommonDropdownFormField(
                            label: AppTexts.position,
                            value: politicianController
                                .localAnnounceCandidacy.value.position,
                            isRequired: true,
                            hintText: Text(
                              AppTexts.position,
                              style: AppTextStyle.bodyNormalRegular.copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.generalPlaceHolder),
                            ),
                            items: (appConfigController.positions)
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
                                  .position = value;
                              politicianController.update();
                              return null;
                            },
                            onSaved: (value) {
                              politicianController.localAnnounceCandidacy.value
                                  .position = value;
                              politicianController.update();
                              return null;
                            },
                          );
                        }),

                        WidgetSpacer(
                          height: 16.h,
                        ),

                        ///party affiliation dropdown
                        CommonDropdownFormField(
                          value: politicianController
                              .localAnnounceCandidacy.value.partyAffiliation,
                          label: AppTexts.partyAffiliation,
                          isRequired: false,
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
                            return null;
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
                                          .localAnnounceCandidacy.value,
                                      fromProfile:
                                          showAppBar == true ? true : false);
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
