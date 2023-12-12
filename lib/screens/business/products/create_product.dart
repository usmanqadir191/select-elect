import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_vendor/product/local_add_product.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_switch.dart';
import 'package:select_elect/screens/components/selected_media/selected_image.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/auto_complete_textfield.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class CreateNewProduct extends StatelessWidget {
  final bool fromEdit;

  const CreateNewProduct({super.key, required this.fromEdit});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(
            onLeadingTap: () {
              vendorController.localCreateProduct.value = LocalAddProduct();
              vendorController.categoryController.clear();
              vendorController.subCategoryController.clear();
              vendorController.update();
              Get.back();
            },
            showBackButton: true,
            centerTitle: false,
            title: fromEdit ? AppTexts.editProduct : AppTexts.addProduct,
            elevation: 5,
            actions: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: MainButton(
                    onTap: () async {
                      await vendorController.createNewProductApi();
                    },
                    padding: EdgeInsets.only(bottom: 3.h, left: 6.w, right: 6.w),
                    textColor: AppColors.white,
                    isActive: vendorController.createProductValidation(),
                    title: fromEdit ? AppTexts.edit : AppTexts.create),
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
                        color:
                            vendorController.localCreateProduct.value.isTopProduct == "1"
                                ? AppColors.primary
                                : AppColors.white,
                        border: Border.all(
                            color:
                                vendorController.localCreateProduct.value.isTopProduct ==
                                        "1"
                                    ? AppColors.primary
                                    : AppColors.generalTertiary,
                            width: 1),
                        borderRadius: BorderRadius.circular(100.r)),
                    child: CustomSwitch(
                        value:
                            vendorController.localCreateProduct.value.isTopProduct == "1"
                                ? true
                                : false,
                        onChanged: (value) {
                          vendorController.localCreateProduct.value.isTopProduct =
                              value == true ? "1" : "0";
                          vendorController.update();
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
                  initialText: vendorController.localCreateProduct.value.productName,
                  hintText: "e.g T-Shirt",
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    vendorController.addUpProductDetailToLocal(
                        value, ProductDetailsEnums.name);
                  },
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onChanged: (value) {
                    vendorController.addUpProductDetailToLocal(
                        value, ProductDetailsEnums.name);
                    vendorController.update();
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),

              ///position name text field
              TextFieldWithSuggestion(
                controller: vendorController.categoryController,
                outerLabelText: AppTexts.categoryName,
                isRequired: true,
                showLabel: true,
                filled: false,
                hintText: "e.g T-Shirt",
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (String? newValue) {
                  vendorController.categoryController.text = newValue ?? "";
                  vendorController.addUpProductDetailToLocal(
                      newValue, ProductDetailsEnums.categoryName);
                },
                onChanged: (String? newValue) {
                  vendorController.categoryController.text = newValue ?? "";
                  vendorController.localCreateProduct.value.categoryId = null;
                  vendorController.addUpProductDetailToLocal(
                      newValue, ProductDetailsEnums.categoryName);
                },
                suggestions: vendorController.globalCategoryList,
                onItemSubmitted: (value) {
                  vendorController.categoryController.text = value.title ?? "";
                  try {
                    vendorController.globalSubCategoryList.value =
                        value.subCategories ?? [];
                  } catch (e) {
                    log("exception => ${e.toString()}");
                  }
                  vendorController.addUpProductDetailToLocal(
                      value.id, ProductDetailsEnums.categoryId);
                },
                validator: (value) {
                  return simpleValidator(value, null);
                },
                itemBuilder: (context, item) {
                  return ListTile(
                    title: Text(item.title!),
                  );
                },
                itemFilter: (item, query) {
                  return item.title!.toLowerCase().contains(query.toLowerCase());
                },
                itemSorter: (a, b) {
                  return a.title!.compareTo(b.title!);
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),

              ///position name text field
              TextFieldWithSuggestion(
                controller: vendorController.subCategoryController,
                outerLabelText: AppTexts.subCategoryName,
                isRequired: true,
                showLabel: true,
                filled: false,
                hintText: "e.g Half Sleeves",
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (String? newValue) {
                  vendorController.subCategoryController.text = newValue ?? "";

                  vendorController.addUpProductDetailToLocal(
                      newValue, ProductDetailsEnums.subCategoryName);
                },
                onChanged: (String? newValue) {
                  vendorController.subCategoryController.text = newValue ?? "";
                  vendorController.localCreateProduct.value.subCategoryId = null;
                  vendorController.addUpProductDetailToLocal(
                      newValue, ProductDetailsEnums.subCategoryName);
                },
                suggestions: vendorController.globalSubCategoryList,
                onItemSubmitted: (value) {
                  vendorController.subCategoryController.text = value.title;
                  vendorController.addUpProductDetailToLocal(
                      value.id, ProductDetailsEnums.subCategoryId);
                },
                validator: (value) {
                  return simpleValidator(value, null);
                },
                itemBuilder: (context, item) {
                  return ListTile(
                    title: Text(item.title!),
                  );
                },
                itemFilter: (item, query) {
                  return item.title!.toLowerCase().contains(query.toLowerCase());
                },
                itemSorter: (a, b) {
                  return a.title!.compareTo(b.title!);
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.price,
                  isRequired: true,
                  hintText: "e.g \$10",
                  initialText: vendorController.localCreateProduct.value.price,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  inputType: TextInputType.number,
                  onSaved: (value) {
                    vendorController.addUpProductDetailToLocal(
                        value, ProductDetailsEnums.price);
                  },
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onChanged: (value) {
                    vendorController.addUpProductDetailToLocal(
                        value, ProductDetailsEnums.price);
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.description,
                  isRequired: false,
                  hintText: AppTexts.writeAboutYourProducts,
                  initialText: vendorController.localCreateProduct.value.description,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    vendorController.addUpProductDetailToLocal(
                        value, ProductDetailsEnums.description);
                  },
                  maxLines: 7,
                  minLines: 5,
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onChanged: (value) {
                    vendorController.addUpProductDetailToLocal(
                        value, ProductDetailsEnums.description);
                  },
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
              if ((vendorController.localCreateProduct.value.productMedia?.isEmpty ??
                      true) &&
                  (vendorController.localCreateProduct.value.previousMedia?.isEmpty ??
                      true))
                AddMediaPlaceholder(
                  onPressed: () async {
                    Util.editProfilePicture(
                      AppTexts.pickProductsImage,
                      () async {
                        List<XFile>? images =
                            await Util.pickImage(source: ImageSource.camera);
                        Get.back();
                        vendorController
                            .addedSelectedImagesToCreatePostModel(images ?? []);
                      },
                      () async {
                        List<XFile>? images =
                            await Util.pickImage(source: ImageSource.gallery);
                        Get.back();
                        vendorController
                            .addedSelectedImagesToCreatePostModel(images ?? []);
                      },
                      closeText: "Close",
                    );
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
                              (vendorController.localCreateProduct.value.productMedia
                                          ?.length ??
                                      0) +
                                  (vendorController.localCreateProduct.value.previousMedia
                                          ?.length ??
                                      0)) &&
                          ((vendorController.localCreateProduct.value.productMedia
                                          ?.length ??
                                      0) +
                                  (vendorController.localCreateProduct.value.previousMedia
                                          ?.length ??
                                      0)) <
                              4) {
                        return AddMediaPlaceholder(
                          onPressed: () async {
                            Util.editProfilePicture(
                              AppTexts.pickProductsImage,
                              () async {
                                log("cameraaaa");
                                List<XFile>? images =
                                    await Util.pickImage(source: ImageSource.camera);
                                Get.back();
                                vendorController
                                    .addedSelectedImagesToCreatePostModel(images ?? []);
                              },
                              () async {
                                List<XFile>? images =
                                    await Util.pickImage(source: ImageSource.gallery);
                                Get.back();
                                vendorController
                                    .addedSelectedImagesToCreatePostModel(images ?? []);
                              },
                              closeText: "Close",
                            );
                          },
                          height: 160.h,
                          width: 358.w,
                          isAddMore: true,
                          title: AppTexts.mediaGuidelineText,
                        );
                      } else {
                        return ImageSelectedWidget(
                          networkImagePath: vendorController
                                  .functionToDisplayMediaFromPreviousListOrCurrentMediaList(
                                      index)
                              ? vendorController.localCreateProduct.value
                                  .previousMedia![index].mediaPath!
                              : null,
                          image: vendorController
                                  .functionToDisplayMediaFromPreviousListOrCurrentMediaList(
                                      index)
                              ? null
                              : vendorController
                                  .localCreateProduct
                                  .value
                                  .productMedia![index -
                                      (vendorController.localCreateProduct.value
                                              .previousMedia?.length ??
                                          0)]
                                  .mediaFile!,
                          previewOnTap: () {
                            Get.put(MediaPreviewController());
                            Get.find<MediaPreviewController>().updateFile(vendorController
                                .localCreateProduct.value.productMedia![index]);
                            Get.find<MediaPreviewController>().update();
                            Get.toNamed(routeImagePreview)
                                ?.then((value) => Get.delete<MediaPreviewController>());
                          },
                          onTap: () async {
                            if ((vendorController
                                        .localCreateProduct.value.previousMedia?.length ??
                                    0) >
                                index) {
                              vendorController.localCreateProduct.value.deletedMedia ??=
                                  [];
                              vendorController.localCreateProduct.value.deletedMedia?.add(
                                  vendorController.localCreateProduct.value
                                      .previousMedia![index].id!);
                              vendorController.update();
                              vendorController.localCreateProduct.value.previousMedia!
                                  .removeAt(index);
                            } else {
                              vendorController.localCreateProduct.value.productMedia!
                                  .remove(vendorController
                                          .localCreateProduct.value.productMedia![
                                      index -
                                          (vendorController.localCreateProduct.value
                                                  .previousMedia?.length ??
                                              0)]);
                              vendorController.update();
                            }
                          },
                        );
                      }
                    },
                    itemCount: vendorController.returnItemCountForPostMedia()),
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
