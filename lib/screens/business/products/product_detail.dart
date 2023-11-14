import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/add_to_card_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/job_components/job_filter.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_media_widget.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ProductDetailsScreen extends StatelessWidget {
  final bool fromProfile;

  const ProductDetailsScreen({Key? key, required this.fromProfile})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        bottomNavigationBar: fromProfile == false
            ? Container(
                height: 90.h,
                padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                decoration: BoxDecoration(color: AppColors.white, boxShadow: [
                  BoxShadow(
                    color: AppColors.primary700.withOpacity(0.16),
                    blurRadius: 24,
                    spreadRadius: 0,
                    offset: const Offset(0, -8),
                  )
                ]),
                child: GestureDetector(
                  onTap: () {
                    Get.toNamed(routeViewCart);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    decoration: BoxDecoration(
                        color: AppColors.primary100,
                        borderRadius: BorderRadius.circular(8.r)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 4.h, horizontal: 9.w),
                          decoration: BoxDecoration(
                              color: AppColors.primary700,
                              borderRadius: BorderRadius.circular(4.r)),
                          child: Text(
                            "1",
                            style: AppTextStyle.captionBold
                                .copyWith(color: AppColors.white),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            AppTexts.viewCart,
                            style: AppTextStyle.bodyNormalBold
                                .copyWith(color: AppColors.primary700),
                          ),
                        ),
                        Text(
                          "\$0.0",
                          style: AppTextStyle.bodyNormalBold
                              .copyWith(color: AppColors.primary700),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : const SizedBox(),
        appBar: customAppBar(
          showBackButton: true,
          centerTitle: false,
          actions: [
            SvgPicture.asset(
              AppAssets.search,
            ),
            WidgetSpacer(
              width: 4.w,
            ),
            CommonPopUpMenuButton(
              items: const [
                [AppTexts.share, AppAssets.share1],
                [AppTexts.copyLink, AppAssets.copyLinkWhite],
                [AppTexts.hideProduct, AppAssets.eyeCross],
                [AppTexts.deleteProduct, AppAssets.delete]
              ],
              onSelected: (value) async {
                if (value == 0) {
                } else if (value == 1) {
                } else if (value == 2) {
                  if (kDebugMode) {
                    //Get.toNamed(routeEditPoliticianProfile);
                  }
                } else if (value == 3) {
                  vendorController.deleteProductRequest(
                      vendorController.productDetail.value.id ?? 0);
                }
              },
            ),
            WidgetSpacer(
              width: 8.w,
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              PostMediaWidget(
                height: 200.h,
                borderRadious: 0,
                counterAlignment: Alignment.bottomCenter,
                postMedia: vendorController.productDetail.value.medias ?? [],
                currentMedia: 1,
                mediaOnTap: () {
                  ///TODO of product media on tap
                },
                onPageChanged: (int page) {
                  ///TODO of product image's page onChanged
                },
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (fromProfile)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: MainButton(
                          title: AppTexts.editProduct,
                          isActive: true,
                          onTap: () {
                            Get.toNamed(routeCreateProduct, arguments: true);
                          },
                        ),
                      )
                    else
                      vendorController.isProductAddToCart.isFalse
                          ? Padding(
                              padding: EdgeInsets.symmetric(vertical: 16.h),
                              child: MainButton(
                                title: AppTexts.addToCart,
                                isIconLeft: true,
                                icon: AppAssets.add,
                                isActive: true,
                                onTap: () {
                                  vendorController.isProductAddToCart.toggle();
                                  vendorController.update();

                                  ///TODO of edit product
                                },
                              ),
                            )
                          : Padding(
                              padding: EdgeInsets.symmetric(vertical: 16.h),
                              child: AddToCartButton(
                                text: "1",
                                minusOnTap: () {},
                                plusOnTap: () {},
                                padding: EdgeInsets.symmetric(
                                    vertical: 14.h, horizontal: 16.w),
                              ),
                            ),
                    if (vendorController.productDetail.value.isTopProduct == 1)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: JobFilterFilled(
                                text: AppTexts.topProduct,
                                isShowIcon: false,
                                bgColor: AppColors.secondary500,
                                onTap: () {}),
                          ),
                        ],
                      ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: Text(
                        "${vendorController.productDetail.value.productTitle}",
                        style: AppTextStyle.headingsH5,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "\$${vendorController.productDetail.value.price}/",
                          style: AppTextStyle.headingH6,
                        ),
                        Text(
                          "1 pcs",
                          style: AppTextStyle.bodyNormalRegular,
                        )
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppTexts.category,
                            style: AppTextStyle.bodyNormalRegular,
                          ),
                          Text(
                            "${(vendorController.productDetail.value.categories?[0].parentCategoryId == null || vendorController.productDetail.value.categories?[0].parentCategoryId == 0) ? (vendorController.productDetail.value.categories?[0].title) : ''}",
                            style: AppTextStyle.bodyNormalRegular,
                          )
                        ],
                      ),
                    ),
                    if (vendorController.productDetail.value.categories != null &&
                        vendorController.productDetail.value.categories!.length > 1)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppTexts.subCategory,
                              style: AppTextStyle.bodyNormalRegular,
                            ),
                            Text(
                              "${(vendorController.productDetail.value.categories?[1].parentCategoryId != null || vendorController.productDetail.value.categories?[1].parentCategoryId == 1) ? (vendorController.productDetail.value.categories?[1].title) : ''}",
                              style: AppTextStyle.bodyNormalRegular,
                            )
                          ],
                        ),
                      ),
                    Padding(
                      padding: EdgeInsets.only(top: 16.h),
                      child: GeneralExpandableText(
                          max:
                              "${vendorController.productDetail.value.description}"
                                          .length >
                                      200
                                  ? 0.24
                                  : 1,
                          mainTextStyle: AppTextStyle.bodyNormalRegular,
                          seeTextStyle: AppTextStyle.bodyNormalBold
                              .copyWith(color: AppColors.statesError500),
                          isExpanded: vendorController.descriptionSeeLess.value,
                          onTap: () {
                            vendorController.updateDescriptionSeeLess(true);

                            ///TODO of see more on product details
                          },
                          lessOnTap: () {
                            vendorController.updateDescriptionSeeLess(false);

                            ///TODO of see less on product details
                          },
                          text:
                              "${vendorController.productDetail.value.description}"),
                    ),
                    WidgetSpacer(
                      height: 32.h,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
