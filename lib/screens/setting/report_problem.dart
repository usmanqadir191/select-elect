import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/local_post_media.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/selected_media/selected_image.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ReportAProblem extends StatelessWidget {
  const ReportAProblem({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserController>(builder: (userController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: userController.reportProblemKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.reportAProblem,
                  style: AppTextStyle.headingsH4.copyWith(fontSize: 32.sp),
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.title,
                    isRequired: true,
                    autoFocused: true,
                    hintText: AppTexts.reportHint,
                    textInputAction: TextInputAction.next,
                    capitalization: TextCapitalization.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                    onSaved: (value) {
                      userController.addUpReportProblemDataToLocalModel(
                          value, ReportProblemEnum.title);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      userController.addUpReportProblemDataToLocalModel(
                          value, ReportProblemEnum.title);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.description,
                    isRequired: true,
                    autoFocused: true,
                    maxLines: 5,
                    minLines: 4,
                    hintText: AppTexts.writeHere,
                    textInputAction: TextInputAction.next,
                    capitalization: TextCapitalization.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                    onSaved: (value) {
                      userController.addUpReportProblemDataToLocalModel(
                          value, ReportProblemEnum.description);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      userController.addUpReportProblemDataToLocalModel(
                          value, ReportProblemEnum.description);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                PhoneFieldWidgets.phoneFieldLabel(
                  labelText: AppTexts.media,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                if (userController.localReportProblem.value.problemMedia == null)
                  AddMediaPlaceholder(
                    onPressed: () async {
                      Util.editProfilePicture(AppTexts.pickImage, () async {
                        List<XFile>? images = await Util.pickImage(source: ImageSource.camera);
                        Get.back();
                        userController.addedSelectedImagesToReportProblemModel(images![0]);
                      }, () async {
                        List<XFile>? images = await Util.pickImage(source: ImageSource.gallery);
                        Get.back();
                        userController.addedSelectedImagesToReportProblemModel(images![0]);
                      }, closeText: AppTexts.remove);
                    },
                    height: 160.h,
                    textStyle: AppTextStyle.bodySmallRegular.copyWith(
                      color: AppColors.generalSecondary,
                    ),
                    width: double.infinity,
                    title: AppTexts.reportProblemImageGuide,
                  )
                else
                  ImageSelectedWidget(
                    height: 240.h,
                    width: 358.w,
                    networkImagePath: null,
                    image: userController.localReportProblem.value.problemMedia,
                    previewOnTap: () {
                      Get.put(MediaPreviewController());
                      Get.find<MediaPreviewController>().updateFile(LocalPostMediaModel(
                        mediaFile: userController.localReportProblem.value.problemMedia,
                        mediaType: MediaTypeEnum.image,
                      ));
                      Get.find<MediaPreviewController>().update();
                      Get.toNamed(routeImagePreview)
                          ?.then((value) => Get.delete<MediaPreviewController>());
                    },
                    onTap: () async {
                      userController.localReportProblem.value.problemMedia = null;
                      userController.update();
                    },
                  ),
                WidgetSpacer(
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    onTap: () {
                      closeKeyBoard(context);
                      if (userController.reportProblemKey.currentState!.validate()) {
                        userController.reportProblemKey.currentState?.save();
                        userController.reportAppProblemRequest();
                      }
                    },
                    isActive: true,
                    title: AppTexts.submit,
                    textColor: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
