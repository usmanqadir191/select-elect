import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/member_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/selected_media/selected_image.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class CreateMeeting extends StatelessWidget {
  const CreateMeeting({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            onLeadingTap: () {
              Get.back();
              meetingController.clearCreatingMeetingLocal();
            },
            actions: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: MainButton(
                    onTap: () async {
                      if (meetingController.createMeetingFormKey.currentState!.validate()) {
                        meetingController.createMeetingFormKey.currentState!.save();
                        if (meetingController.localCreateMeetingModel.value.type == "Physical") {
                          if (meetingController.localCreateMeetingModel.value.venue!.isNotEmpty) {
                            Get.put(MemberController()).getMemberVolunteerListApi(
                                pageId: Get.find<PartyController>()
                                    .myPartyDetails
                                    ?.page
                                    ?.id
                                    ?.toString());
                            Get.toNamed(routeAddInvitees);
                          } else {
                            Util.showErrorSnackBar("Venue is required");
                          }
                        } else if (meetingController.localCreateMeetingModel.value.type ==
                            "Online") {
                          log("jere");
                          if (meetingController
                              .localCreateMeetingModel.value.meetingLink!.isNotEmpty) {
                            Get.put(MemberController()).getMemberVolunteerListApi(
                                pageId: Get.find<PartyController>()
                                    .myPartyDetails
                                    ?.page
                                    ?.id
                                    ?.toString());
                            Get.toNamed(routeAddInvitees);
                          } else {
                            Util.showErrorSnackBar("Meeting link is required");
                          }
                        }
                      }
                    },
                    padding: EdgeInsets.only(bottom: 3.h, left: 6.w, right: 6.w),
                    textColor: AppColors.white,
                    isActive: meetingController.checkValidationOnCreateMeeting(),
                    title: AppTexts.next),
              ),
            ]),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: meetingController.createMeetingFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(height: 16.h),
                Text(
                  AppTexts.createMeeting,
                  style: AppTextStyle.headingsH5,
                ),
                WidgetSpacer(height: 16.h),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.meetingAgenda,
                    isRequired: true,
                    hintText: "Agenda",
                    enabled: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      meetingController.addUpMeetingDataToLocalModel(value, AddMeetingEnums.agenda);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      meetingController.addUpMeetingDataToLocalModel(value, AddMeetingEnums.agenda);
                      meetingController.update();
                    },
                    filled: false),
                WidgetSpacer(height: 16.h),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.date,
                    isRequired: true,
                    controller: meetingController.meetingDate,
                    hintText: "13 Nov,2023",
                    enabled: true,
                    readOnly: true,
                    onTap: () {
                      meetingController.openCalender(context);
                    },
                    suffixSvg: AppAssets.calender,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {},
                    validator: (value) {
                      return simpleValidator(value ?? "", null);
                    },
                    onChanged: (value) {
                      meetingController.addUpMeetingDataToLocalModel(value, AddMeetingEnums.date);
                      meetingController.update();
                    },
                    filled: false),
                WidgetSpacer(height: 16.h),
                Row(
                  children: [
                    Text(
                      AppTexts.time,
                      style: AppTextStyle.bodySmallMedium,
                    ),
                    Text(
                      "*",
                      style: AppTextStyle.bodySmallMedium.copyWith(color: AppColors.secondary500),
                    ),
                  ],
                ),
                WidgetSpacer(height: 8.h),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: AppTexts.date,
                          controller: meetingController.startTime,
                          showLabel: false,
                          isRequired: false,
                          hintText: "Start",
                          readOnly: true,
                          enabled: true,
                          onTap: () {
                            meetingController.openTimePicker(context, true);
                          },
                          suffixSvg: AppAssets.clockSvg,
                          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {},
                          validator: (value) {
                            return simpleValidator(value ?? "", null);
                          },
                          onChanged: (value) {
                            meetingController.addUpMeetingDataToLocalModel(
                                value, AddMeetingEnums.startTime);
                            meetingController.update();
                          },
                          filled: false),
                    ),
                    WidgetSpacer(width: 8.w),
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: AppTexts.date,
                          controller: meetingController.endTime,
                          showLabel: false,
                          isRequired: false,
                          hintText: "End",
                          readOnly: true,
                          onTap: () {
                            meetingController.openTimePicker(context, false);
                          },
                          enabled: true,
                          suffixSvg: AppAssets.clockSvg,
                          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {},
                          validator: (value) {
                            return simpleValidator(value, null);
                          },
                          onChanged: (value) {
                            meetingController.addUpMeetingDataToLocalModel(
                                value, AddMeetingEnums.endTime);
                            meetingController.update();
                          },
                          filled: false),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                PhoneFieldWidgets.phoneFieldLabel(labelText: AppTexts.type, isRequired: true),
                WidgetSpacer(
                  height: 8.h,
                ),
                CommonRadioTile(
                    selectedValue: meetingController.localCreateMeetingModel.value.type ?? "",
                    radioButtonValue: AppTexts.physical,
                    isImageRequired: false,
                    onPressed: () {
                      meetingController.addUpMeetingDataToLocalModel(
                          "Physical", AddMeetingEnums.type);
                      meetingController.update();
                    }),
                WidgetSpacer(
                  height: 8.h,
                ),
                if (meetingController.localCreateMeetingModel.value.type == "Physical")
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.date,
                      showLabel: false,
                      isRequired: false,
                      hintText: "Venue",
                      enabled: true,
                      suffixSvg: AppAssets.marker,
                      suffixHeight: 20.h,
                      suffixWidth: 20.h,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        meetingController.addUpMeetingDataToLocalModel(
                            value, AddMeetingEnums.venue);
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        meetingController.addUpMeetingDataToLocalModel(
                            value, AddMeetingEnums.venue);
                        meetingController.update();
                      },
                      filled: false),
                WidgetSpacer(
                  height: 8.h,
                ),
                CommonRadioTile(
                    selectedValue: meetingController.localCreateMeetingModel.value.type ?? "",
                    radioButtonValue: AppTexts.online,
                    isImageRequired: false,
                    onPressed: () {
                      meetingController.addUpMeetingDataToLocalModel(
                          "Online", AddMeetingEnums.type);
                      meetingController.update();
                    }),
                WidgetSpacer(
                  height: 8.h,
                ),
                if (meetingController.localCreateMeetingModel.value.type == "Online")
                  CommonTextFieldNewWithLabel(
                      outerLabelText: "",
                      showLabel: false,
                      isRequired: false,
                      hintText: "Meeting Link",
                      enabled: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        meetingController.addUpMeetingDataToLocalModel(
                            value, AddMeetingEnums.meetingLink);
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        meetingController.addUpMeetingDataToLocalModel(
                            value, AddMeetingEnums.meetingLink);
                        meetingController.update();
                      },
                      filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.description,
                    isRequired: false,
                    hintText: AppTexts.writeHere,
                    enabled: true,
                    maxLines: 6,
                    minLines: 5,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      meetingController.addUpMeetingDataToLocalModel(
                          value, AddMeetingEnums.description);
                    },
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {
                      meetingController.addUpMeetingDataToLocalModel(
                          value, AddMeetingEnums.description);
                      meetingController.update();
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                PhoneFieldWidgets.phoneFieldLabel(
                  labelText: AppTexts.attachment,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                if ((meetingController.localCreateMeetingModel.value.meetingMedia?.isEmpty ??
                        true) &&
                    (meetingController.localCreateMeetingModel.value.previousMedia?.isEmpty ??
                        true))
                  AddMediaPlaceholder(
                    onPressed: () async {
                      Util.editProfilePicture(AppTexts.pickImage, () async {
                        List<XFile>? images = await Util.pickImage(source: ImageSource.camera);
                        Get.back();
                        meetingController.addedSelectedImagesToCreateMeetingModel(images ?? []);
                      }, () async {
                        List<XFile>? images = await Util.pickImage(source: ImageSource.gallery);
                        Get.back();
                        meetingController.addedSelectedImagesToCreateMeetingModel(images ?? []);
                      }, closeText: "Close");

                      // List<XFile>? images =
                      //     await Util.pickImage(source: ImageSource.gallery);
                      // meetingController
                      //     .addedSelectedImagesToCreateMeetingModel(images ?? []);
                    },
                    height: 160.h,
                    textStyle: AppTextStyle.bodySmallRegular.copyWith(
                      color: AppColors.generalSecondary,
                    ),
                    width: double.infinity,
                    title: AppTexts.productImageGuide,
                  )
                else
                  GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 140.h,
                          crossAxisSpacing: 8.h,
                          mainAxisSpacing: 8.h),
                      itemBuilder: (BuildContext context, int index) {
                        if ((index ==
                                (meetingController
                                            .localCreateMeetingModel.value.meetingMedia?.length ??
                                        0) +
                                    (meetingController
                                            .localCreateMeetingModel.value.previousMedia?.length ??
                                        0)) &&
                            ((meetingController
                                            .localCreateMeetingModel.value.meetingMedia?.length ??
                                        0) +
                                    (meetingController
                                            .localCreateMeetingModel.value.previousMedia?.length ??
                                        0)) <
                                4) {
                          return AddMediaPlaceholder(
                            onPressed: () async {
                              Util.editProfilePicture(AppTexts.pickImage, () async {
                                List<XFile>? images =
                                    await Util.pickImage(source: ImageSource.camera);
                                Get.back();
                                meetingController
                                    .addedSelectedImagesToCreateMeetingModel(images ?? []);
                              }, () async {
                                List<XFile>? images =
                                    await Util.pickImage(source: ImageSource.gallery);
                                Get.back();
                                meetingController
                                    .addedSelectedImagesToCreateMeetingModel(images ?? []);
                              }, closeText: "Close");
                            },
                            height: 160.h,
                            width: 358.w,
                            isAddMore: true,
                            title: AppTexts.mediaGuidelineText,
                          );
                        } else {
                          return ImageSelectedWidget(
                            networkImagePath: meetingController
                                    .functionToDisplayMediaFromPreviousListOrCurrentMediaList(index)
                                ? (meetingController.localCreateMeetingModel.value
                                        .previousMedia?[index].mediaPath ??
                                    "")
                                : null,
                            image: meetingController
                                    .functionToDisplayMediaFromPreviousListOrCurrentMediaList(index)
                                ? meetingController
                                    .localCreateMeetingModel
                                    .value
                                    .meetingMedia![index -
                                        (meetingController.localCreateMeetingModel.value
                                                .previousMedia?.length ??
                                            0)]
                                    .mediaFile!
                                : null,
                            previewOnTap: () {
                              Get.put(MediaPreviewController());
                              Get.find<MediaPreviewController>().updateFile(meetingController
                                  .localCreateMeetingModel.value.meetingMedia![index]);
                              Get.find<MediaPreviewController>().update();
                              Get.toNamed(routeImagePreview)
                                  ?.then((value) => Get.delete<MediaPreviewController>());
                            },
                            onTap: () async {
                              // if ((meetingController.localCreateMeetingModel.value.previousMedia?.length ??
                              //         0) >
                              //     index) {
                              //   vendorController.localCreateProduct.value.deletedMedia ??=
                              //       [];
                              //   vendorController.localCreateProduct.value.deletedMedia?.add(
                              //       vendorController.localCreateProduct.value
                              //           .previousMedia![index].id!);
                              //   vendorController.update();
                              //   vendorController.localCreateProduct.value.previousMedia!
                              //       .removeAt(index);
                              // } else {
                              meetingController.localCreateMeetingModel.value.meetingMedia!.remove(
                                  meetingController.localCreateMeetingModel.value.meetingMedia![
                                      index -
                                          (meetingController.localCreateMeetingModel.value
                                                  .previousMedia?.length ??
                                              0)]);
                              meetingController.update();
                              //  }
                            },
                          );
                        }
                      },
                      itemCount: meetingController.returnItemCountForMeetingMedia()),
                WidgetSpacer(
                  height: 48.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
