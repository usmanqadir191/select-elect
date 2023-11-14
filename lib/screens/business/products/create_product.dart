import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_switch.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class CreateNewProduct extends StatelessWidget {
  const CreateNewProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(
            onLeadingTap: () {
              Get.back();
            },
            showBackButton: true,
            centerTitle: false,
            title: AppTexts.addProduct,
            elevation: 5,
            actions: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: MainButton(
                    onTap: () async {},
                    padding:
                        EdgeInsets.symmetric(vertical: 6.h, horizontal: 6.w),
                    textColor: AppColors.white,
                    isActive: false,
                    titleStyle: AppTextStyle.bodySmallBold
                        .copyWith(color: AppColors.generalOnDisabled),
                    title: AppTexts.create),
              )
            ]),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        AppTexts.setAsATopProduct,
                        style: AppTextStyle.bodySmallMedium,
                      ),
                      WidgetSpacer(
                        width: 4.w,
                      ),
                      SvgPicture.asset(AppAssets.interrogationSvg),
                    ],
                  ),
                  Container(
                    height: 40.h,
                    decoration: BoxDecoration(
                        color: vendorController.localAddVendor.value
                                    .vendorDetailModel?.isUnionShop ==
                                1
                            ? AppColors.primary
                            : AppColors.white,
                        border: Border.all(
                            color: vendorController.localAddVendor.value
                                        .vendorDetailModel?.isUnionShop ==
                                    1
                                ? AppColors.primary
                                : AppColors.generalTertiary,
                            width: 1),
                        borderRadius: BorderRadius.circular(100.r)),
                    child: CustomSwitch(
                        value: vendorController.localAddVendor.value
                                    .vendorDetailModel?.isUnionShop ==
                                1
                            ? true
                            : false,
                        onChanged: (value) {
                          vendorController.addUpVendorDetailToLocal(
                              value == true ? 1 : 0,
                              VendorDetailEnums.unionShop);
                        }),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.productName,
                  isRequired: true,
                  hintText: "e.g T-Shirt",
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {},
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onChanged: (value) {},
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.categoryName,
                  isRequired: true,
                  hintText: "e.g T-Shirt",
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {},
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onChanged: (value) {},
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.subCategoryName,
                  isRequired: false,
                  hintText: "e.g Half Sleeves",
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {},
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onChanged: (value) {},
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.price,
                  isRequired: true,
                  hintText: "e.g \$10",
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {},
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onChanged: (value) {},
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.description,
                  isRequired: false,
                  hintText: AppTexts.writeAboutYourProducts,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {},
                  maxLines: 7,
                  minLines: 5,
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onChanged: (value) {},
                  filled: false),

              WidgetSpacer(
                height: 16.h,
              ),
              Text(
                AppTexts.media,
                style: AppTextStyle.bodySmallMedium.copyWith(
                  fontSize: 14.sp,
                ),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              // if (homeController.createPostModel.value.postMedia?.isEmpty ??
              //     true)
              AddMediaPlaceholder(
                onPressed: () async {
                  List<XFile>? images = await Util.pickImage();
                  // homeController
                  //     .addedSelectedImagesToPostModel(images ?? []);
                },
                height: 160.h,
                textStyle: AppTextStyle.bodySmallRegular.copyWith(
                  color: AppColors.generalSecondary,
                ),
                width: double.infinity,
                title: AppTexts.productImageGuide,
              ),
              // else
              //   GridView.builder(
              //     shrinkWrap: true,
              //     physics: const NeverScrollableScrollPhysics(),
              //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //         crossAxisCount: 2,
              //         mainAxisExtent: 140.h,
              //         crossAxisSpacing: 8.h,
              //         mainAxisSpacing: 8.h),
              //     itemBuilder: (BuildContext context, int index) {
              //       if ((index ==
              //           homeController
              //               .createPostModel.value.postMedia!.length) &&
              //           homeController
              //               .createPostModel.value.postMedia!.length <
              //               4) {
              //         return AddMediaPlaceholder(
              //           onPressed: () async {
              //             List<XFile>? images = await Util.pickImage();
              //             homeController
              //                 .addedSelectedImagesToPostModel(images ?? []);
              //           },
              //           height: 160.h,
              //           width: 358.w,
              //           isAddMore: true,
              //           title: AppTexts.mediaGuidelineText,
              //         );
              //       } else {
              //         return ImageSelectedWidget(
              //           image: homeController.createPostModel.value
              //               .postMedia![index].mediaFile!,
              //           previewOnTap: () {
              //             mediaPreviewCon.updateFile(homeController
              //                 .createPostModel.value.postMedia![index]);
              //             mediaPreviewCon.update();
              //             Get.toNamed(routeImagePreview);
              //           },
              //           onTap: () {
              //             homeController.createPostModel.value.postMedia!
              //                 .remove(homeController
              //                 .createPostModel.value.postMedia![index]);
              //             homeController.update();
              //           },
              //         );
              //       }
              //     },
              //     itemCount: (homeController
              //         .createPostModel.value.postMedia?.length ??
              //         0) <
              //         4
              //         ? ((homeController
              //         .createPostModel.value.postMedia?.length ??
              //         0) +
              //         1)
              //         : homeController
              //         .createPostModel.value.postMedia?.length ??
              //         0,
              //   ),

              WidgetSpacer(
                height: Platform.isIOS ? 48.h : 32.h,
              ),
            ],
          ),
        ),
      );
    });
  }
}
