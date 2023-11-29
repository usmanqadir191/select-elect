import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/util.dart';

class CreateMeeting extends StatelessWidget {
  const CreateMeeting({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: MainButton(
                onTap: () async {
                  Get.toNamed(routeAddInvitees);
                },
                padding: EdgeInsets.only(bottom: 3.h, left: 6.w, right: 6.w),
                textColor: AppColors.white,
                isActive: true,
                title: AppTexts.next),
          ),
        ]),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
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
                  onSaved: (value) {},
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {},
                  filled: false),
              WidgetSpacer(height: 16.h),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.date,
                  isRequired: true,
                  hintText: "13 Nov,2023",
                  enabled: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {},
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {},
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
                    style: AppTextStyle.bodySmallMedium
                        .copyWith(color: AppColors.secondary500),
                  ),
                ],
              ),
              WidgetSpacer(height: 8.h),
              Row(
                children: [
                  Expanded(
                    child: CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.date,
                        showLabel: false,
                        isRequired: false,
                        hintText: "Start",
                        enabled: true,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                        onSaved: (value) {},
                        validator: (value) {
                          return null;
                        },
                        onChanged: (value) {},
                        filled: false),
                  ),
                  WidgetSpacer(width: 8.w),
                  Expanded(
                    child: CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.date,
                        showLabel: false,
                        isRequired: false,
                        hintText: "End",
                        enabled: true,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                        onSaved: (value) {},
                        validator: (value) {
                          return null;
                        },
                        onChanged: (value) {},
                        filled: false),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              PhoneFieldWidgets.phoneFieldLabel(
                  labelText: AppTexts.type, isRequired: true),
              WidgetSpacer(
                height: 8.h,
              ),
              CommonRadioTile(
                  selectedValue: "Physical",
                  radioButtonValue: AppTexts.physical,
                  isImageRequired: false,
                  onPressed: () {
                    // politiciansController.updateGenderSelection(AppTexts.male);
                    // politiciansController.addUpPoliticianOfficialInfo(
                    //     AppTexts.male, PoliticianOfficialInfoEnums.gender);
                  }),
              WidgetSpacer(
                height: 8.h,
              ),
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
                  onSaved: (value) {},
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {},
                  filled: false),
              WidgetSpacer(
                height: 8.h,
              ),
              CommonRadioTile(
                  selectedValue: "",
                  radioButtonValue: AppTexts.online,
                  isImageRequired: false,
                  onPressed: () {
                    // politiciansController.updateGenderSelection(AppTexts.female);
                    // politiciansController.addUpPoliticianOfficialInfo(
                    //     AppTexts.female, PoliticianOfficialInfoEnums.gender);
                  }),
              WidgetSpacer(
                height: 8.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.date,
                  showLabel: false,
                  isRequired: false,
                  hintText: "Meeting Link",
                  enabled: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {},
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {},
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
                  onSaved: (value) {},
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {},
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
              AddMediaPlaceholder(
                onPressed: () async {
                  List<XFile>? images = await Util.pickImage(source: ImageSource.gallery);
                  // vendorController
                  //     .addedSelectedImagesToCreatePostModel(images ?? []);
                },
                height: 160.h,
                textStyle: AppTextStyle.bodySmallRegular.copyWith(
                  color: AppColors.generalSecondary,
                ),
                width: double.infinity,
                title: AppTexts.meetingImageGuide,
              ),
              WidgetSpacer(
                height: 44.h,
              ),
              // else
              // GridView.builder(
              // shrinkWrap: true,
              // physics: const NeverScrollableScrollPhysics(),
              // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //     crossAxisCount: 2,
              //     mainAxisExtent: 140.h,
              //     crossAxisSpacing: 8.h,
              //     mainAxisSpacing: 8.h),
              // itemBuilder: (BuildContext context, int index) {
              //   if ((index ==
              //       (vendorController.localCreateProduct.value
              //           .productMedia?.length ??
              //           0) +
              //           (vendorController.localCreateProduct.value
              //               .previousMedia?.length ??
              //               0)) &&
              //       ((vendorController.localCreateProduct.value
              //           .productMedia?.length ??
              //           0) +
              //           (vendorController.localCreateProduct.value
              //               .previousMedia?.length ??
              //               0)) <
              //           4) {
              //     return AddMediaPlaceholder(
              //       onPressed: () async {
              //         List<XFile>? images = await Util.pickImage();
              //         vendorController
              //             .addedSelectedImagesToCreatePostModel(
              //             images ?? []);
              //       },
              //       height: 160.h,
              //       width: 358.w,
              //       isAddMore: true,
              //       title: AppTexts.mediaGuidelineText,
              //     );
              //   } else {
              //     return ImageSelectedWidget(
              //       networkImagePath: vendorController
              //           .functionToDisplayMediaFromPreviousListOrCurrentMediaList(
              //           index)
              //           ? vendorController.localCreateProduct.value
              //           .previousMedia![index].mediaPath!
              //           : null,
              //       image: vendorController
              //           .functionToDisplayMediaFromPreviousListOrCurrentMediaList(
              //           index)
              //           ? null
              //           : vendorController
              //           .localCreateProduct
              //           .value
              //           .productMedia![index -
              //           (vendorController.localCreateProduct.value
              //               .previousMedia?.length ??
              //               0)]
              //           .mediaFile!,
              //       previewOnTap: () {
              //         Get.put(MediaPreviewController());
              //         Get.find<MediaPreviewController>().updateFile(
              //             vendorController.localCreateProduct.value
              //                 .productMedia![index]);
              //         Get.find<MediaPreviewController>().update();
              //         Get.toNamed(routeImagePreview)?.then((value) =>
              //             Get.delete<MediaPreviewController>());
              //       },
              //       onTap: () async {
              //         if ((vendorController.localCreateProduct.value
              //             .previousMedia?.length ??
              //             0) >
              //             index) {
              //           vendorController
              //               .localCreateProduct.value.deletedMedia ??= [];
              //           vendorController
              //               .localCreateProduct.value.deletedMedia
              //               ?.add(vendorController.localCreateProduct
              //               .value.previousMedia![index].id!);
              //           vendorController.update();
              //           vendorController
              //               .localCreateProduct.value.previousMedia!
              //               .removeAt(index);
              //         } else {
              //           vendorController
              //               .localCreateProduct.value.productMedia!
              //               .remove(vendorController.localCreateProduct
              //               .value.productMedia![
              //           index -
              //               (vendorController
              //                   .localCreateProduct
              //                   .value
              //                   .previousMedia
              //                   ?.length ??
              //                   0)]);
              //           vendorController.update();
              //         }
              //       },
              //     );
              //   }
              // },
              // itemCount: vendorController.returnItemCountForPostMedia()),
            ],
          ),
        ),
      );
    });
  }
}
