import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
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
  const ProductDetailsScreen({Key? key, required this.fromProfile}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        bottomNavigationBar: Container(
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
              log("tappedd");
              Get.toNamed(routeViewCart);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                  color: AppColors.primary100, borderRadius: BorderRadius.circular(8.r)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 9.w),
                    decoration: BoxDecoration(
                        color: AppColors.primary700,
                        borderRadius: BorderRadius.circular(4.r)),
                    child: Text(
                      "3",
                      style: AppTextStyle.captionBold.copyWith(color: AppColors.white),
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
                    "\$234",
                    style:
                        AppTextStyle.bodyNormalBold.copyWith(color: AppColors.primary700),
                  ),
                ],
              ),
            ),
          ),
        ),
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
                postMedia: [
                  PostMedia(
                    mediaType: MediaTypeEnum.image.name,
                    mediaPath:
                        "https://printservices.cornell.edu/sites/printservices/files/docs/featured-products.gif",
                  ),
                  PostMedia(
                      mediaType: MediaTypeEnum.image.name,
                      mediaPath:
                          "https://aecharleston.com/wp-content/uploads/2015/02/PrintingServices.jpg"),
                  PostMedia(
                      mediaPath:
                          "https://printservices.cornell.edu/sites/printservices/files/docs/featured-products.gif"),
                  PostMedia(
                      mediaType: MediaTypeEnum.image.name,
                      mediaPath:
                          "https://aecharleston.com/wp-content/uploads/2015/02/PrintingServices.jpg"),
                ],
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
                            ///TODO of edit product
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
                        "American Hand Flag",
                        style: AppTextStyle.headingsH5,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "\$10/",
                          style: AppTextStyle.headingH6,
                        ),
                        Text(
                          "100 pcs",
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
                            "Banner",
                            style: AppTextStyle.bodyNormalRegular,
                          )
                        ],
                      ),
                    ),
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
                            "Flags",
                            style: AppTextStyle.bodyNormalRegular,
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 16.h),
                      child: GeneralExpandableText(
                          max: "Contrary to popular belief, Lorem Ipsum is not simply random text. "
                                          "It has roots in a piece of classical Latin literature from 45 BC, "
                                          "making it over 2000 years old. Richard McClintock, a Latin professor"
                                          " at Hampden-Sydney College in Virginia, looked up one of the more obscure"
                                          " Latin words, consectetur, from a Lorem Ipsum passage, and going through "
                                          "the cites of the word in classical literature, discovered the undoubtable"
                                          " source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of de Finibus "
                                          "Bonorum et Malorum (The Extremes of Good and Evil) by Cicero, written in 45 BC. "
                                          "This book is a treatise on the theory of ethics, very popular during the Renaissance."
                                          " The first line of Lorem Ipsum, Lorem ipsum dolor sit amet.., comes from a line in "
                                          "section 1.10.32. The standard chunk of Lorem Ipsum used since the 1500s is reproduced "
                                          "below for those interested. Sections 1.10.32 and 1.10.33 from de Finibus Bonorum "
                                          "et Malorum by Cicero are also reproduced in their exact original form, accompanied "
                                          "by English versions from the 1914 translation by H. Rackham."
                                      .length >
                                  200
                              ? 0.24
                              : 1,
                          mainTextStyle: AppTextStyle.bodyNormalRegular,
                          seeTextStyle: AppTextStyle.bodyNormalBold.copyWith(color: AppColors.statesError500),
                          isExpanded: true,
                          onTap: () {
                            ///TODO of see more on product details
                          },
                          lessOnTap: () {
                            ///TODO of see less on product details
                          },
                          text: "Contrary to popular belief, Lorem Ipsum is not simply random text. "
                              "It has roots in a piece of classical Latin literature from 45 BC, "
                              "making it over 2000 years old. Richard McClintock, a Latin professor"
                              " at Hampden-Sydney College in Virginia, looked up one of the more obscure"
                              " Latin words, consectetur, from a Lorem Ipsum passage, and going through "
                              "the cites of the word in classical literature, discovered the undoubtable"
                              " source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of de Finibus "
                              "Bonorum et Malorum (The Extremes of Good and Evil) by Cicero, written in 45 BC. "
                              "This book is a treatise on the theory of ethics, very popular during the Renaissance."
                              " The first line of Lorem Ipsum, Lorem ipsum dolor sit amet.., comes from a line in "
                              "section 1.10.32. The standard chunk of Lorem Ipsum used since the 1500s is reproduced "
                              "below for those interested. Sections 1.10.32 and 1.10.33 from de Finibus Bonorum "
                              "et Malorum by Cicero are also reproduced in their exact original form, accompanied "
                              "by English versions from the 1914 translation by H. Rackham."),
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
