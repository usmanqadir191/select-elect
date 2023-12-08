import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/job_md/apply_job_model.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/add_more_widget.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/job_components/job_education_experience.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ApplyForJob extends StatelessWidget {
  ApplyForJob({super.key});

  GlobalKey<FormState> formKey = GlobalKey();
  ApplyJobModel applyJobModel = ApplyJobModel();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.applyJob,
                  style: AppTextStyle.headingsH5,
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.firstName,
                    isRequired: true,
                    hintText: "John",
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {},
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      applyJobModel.firstName = value;
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.lastName,
                    isRequired: true,
                    hintText: "Doe",
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      applyJobModel.lastName = value;
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {},
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.email,
                    isRequired: true,
                    hintText: "e.g. johndoe@gmail.com",
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      applyJobModel.email = value;
                    },
                    validator: (value) {
                      return emailValidator(value, null);
                    },
                    onChanged: (value) {
                      applyJobModel.email = value;
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  children: [
                    Text(
                      AppTexts.phoneNumber,
                      style: AppTextStyle.bodySmallMedium
                          .copyWith(fontSize: 14.sp),
                    ),
                    Text(
                      "*",
                      style: AppTextStyle.bodySmallMedium.copyWith(
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                IntlPhoneField(
                  disableLengthCheck: true,
                  decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
                  autofocus: false,
                  textInputAction: TextInputAction.done,
                  pickerDialogStyle:
                      PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                  inputFormatters: phoneInputFormatters(),
                  dropdownDecoration:
                      PhoneFieldWidgets.phoneFieldBoxDecoration(),
                  validator: (value) {
                    return phoneValidator(value?.completeNumber, null);
                  },
                  onChanged: (value) {
                    // authenticationController.updateUserLocaleModel(
                    //     value.number, UserDataEnums.phone);
                  },
                  onSaved: (value) {
                    applyJobModel.phoneNumber = value?.completeNumber;
                    // authenticationController.updateUserLocaleModel(
                    //     value?.completeNumber, UserDataEnums.phone);
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.state,
                  isRequired: true,
                  hintText: Text(
                    "e.g. Lawrence",
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                        fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: stats
                      .map((String item) => DropdownMenuItem<String>(
                            value: item,
                            child: Text(
                              item,
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  onChanged: (dynamic value) {
                    applyJobModel.state = value;
                    return null;
                  },
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.city,
                  isRequired: true,
                  hintText: Text(
                    "e.g. Kansas",
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                        fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: stats
                      .map((String item) => DropdownMenuItem<String>(
                            value: item,
                            child: Text(
                              item,
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  onChanged: (dynamic value) {
                    applyJobModel.city = value;
                    return null;
                  },
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.education,
                  style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                if (jobController.localApplyJob.value.educationList != null &&
                    jobController.localApplyJob.value.educationList!.isNotEmpty)
                  ListView.builder(
                      itemCount: (jobController
                                  .localApplyJob.value.educationList?.length ??
                              0) +
                          1,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        if (index ==
                            jobController
                                .localApplyJob.value.educationList?.length) {
                          return AddMoreWidget(
                            title: AppTexts.addEducation,
                            onPressed: () {
                              // politiciansController.localPoliticianModel.value
                              //     .isAddingEducation = true;
                              // politiciansController.update();
                            },
                          );
                        } else {
                          return JobEducationExperience(
                            heading:
                                "${jobController.localApplyJob.value.educationList?[index].degreeName} - ${jobController.localApplyJob.value.educationList?[index].instituteName}",
                            data:
                                "${jobController.localApplyJob.value.educationList?[index].startYear} - ${jobController.localApplyJob.value.educationList?[index].endYear}",
                            showActions: true,
                            removeOnTap: () {
                              Util.deletePoliticianPage(
                                  AppTexts.recordDeleteWaningHeading,
                                  "${jobController.localApplyJob.value.educationList?[index].degreeName} ${AppTexts.recordDeleteWaningDetail}",
                                  () {
                                Get.back();
                                jobController.localApplyJob.value.educationList
                                    ?.removeAt(index);
                              });
                            },
                            editOnTap: () {
                              Util.jobAddExperience();
                              // politiciansController
                              //     .dataAssignmentToEditUpdateEducationalRecord(
                              //         politiciansController
                              //             .localPoliticianModel.value.educations![index]);
                              // politiciansController.update();
                            },
                          );
                        }
                      })
                else
                  AddMoreWidget(
                    onPressed: () {
                      Util.jobAddEducation();
                    },
                    padding:
                        EdgeInsets.symmetric(vertical: 12.h, horizontal: 0.w),
                    title: AppTexts.addEducation,
                  ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.experience,
                  style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                if (jobController.localApplyJob.value.experienceList != null &&
                    jobController
                        .localApplyJob.value.experienceList!.isNotEmpty)
                  ListView.builder(
                      itemCount: (jobController
                                  .localApplyJob.value.experienceList?.length ??
                              0) +
                          1,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        if (index ==
                            jobController
                                .localApplyJob.value.experienceList?.length) {
                          return AddMoreWidget(
                            title: AppTexts.addExperience,
                            onPressed: () {
                              // politiciansController.localPoliticianModel.value
                              //     .isAddingEducation = true;
                              // politiciansController.update();
                            },
                          );
                        } else {
                          return JobEducationExperience(
                            heading:
                                "${jobController.localApplyJob.value.experienceList?[index].designation} - ${jobController.localApplyJob.value.experienceList?[index].organizationName}",
                            data:
                                "${jobController.localApplyJob.value.experienceList?[index].startYear} ",
                            showActions: true,
                            removeOnTap: () {
                              Util.deletePoliticianPage(
                                  AppTexts.recordDeleteWaningHeading,
                                  "${jobController.localApplyJob.value.experienceList?[index].designation} ${AppTexts.recordDeleteWaningDetail}",
                                  () {
                                Get.back();
                                jobController.localApplyJob.value.experienceList
                                    ?.removeAt(index);
                              });
                            },
                            editOnTap: () {
                              Util.jobAddExperience();
                              // politiciansController
                              //     .dataAssignmentToEditUpdateEducationalRecord(
                              //         politiciansController
                              //             .localPoliticianModel.value.educations![index]);
                              // politiciansController.update();
                            },
                          );
                        }
                      })
                else
                  AddMoreWidget(
                    onPressed: () {
                      Util.jobAddExperience();
                    },
                    padding:
                        EdgeInsets.symmetric(vertical: 12.h, horizontal: 0.w),
                    title: AppTexts.addExperience,
                  ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  children: [
                    Text(
                      AppTexts.cvResume,
                      style: AppTextStyle.bodySmallMedium
                          .copyWith(fontSize: 14.sp),
                    ),
                    Text(
                      "*",
                      style: AppTextStyle.bodySmallMedium.copyWith(
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                AddMediaPlaceholder(
                  onPressed: () async {
                    pickFile();
                  },
                  height: 160.h,
                  width: 358.w,
                  isAddMore: false,
                  iconPath: AppAssets.add,
                  textStyle: AppTextStyle.bodySmallRegular
                      .copyWith(color: AppColors.generalSecondary),
                  iconColor: AppColors.primary700,
                  title: AppTexts.cvMediaTitle,
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    title: AppTexts.apply,
                    isActive: true,
                    textColor: AppColors.white,
                    onTap: () {
                      // Get.toNamed(routePostSuccess);
                    },
                  ),
                ),
                WidgetSpacer(
                  height: Platform.isIOS ? 48.h : 24.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
