import 'dart:io';

import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/cart_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_cart.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/add_to_card_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/job_components/job_filter.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_media_widget.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/shimmer/product_detail_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/warning_message/member_request_warning.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ProductDetailsScreen extends StatelessWidget {
  final bool fromProfile;

  const ProductDetailsScreen({Key? key, required this.fromProfile}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(builder: (cartController) {
      return GetBuilder<VendorController>(builder: (vendorController) {
        return Scaffold(
          backgroundColor: AppColors.background,
          bottomNavigationBar: fromProfile == false
              ? Container(
                  height: 90.h,
                  margin: EdgeInsets.only(bottom: Platform.isIOS ? 18.h : 0.h),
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
                              cartController.myCartList.length.toString(),
                              style: AppTextStyle.captionBold.copyWith(color: AppColors.white),
                            ),
                          ),
                          Text(
                            AppTexts.viewCart,
                            style:
                                AppTextStyle.bodyNormalBold.copyWith(color: AppColors.primary700),
                          ),
                          Text(
                            "\$${cartController.calculateTotalPrice()}",
                            style:
                                AppTextStyle.bodyNormalBold.copyWith(color: AppColors.primary700),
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
              CommonPopUpMenuButton(
                items: fromProfile == true
                    ? [
                        const [AppTexts.share, AppAssets.share1],
                        const [AppTexts.copyLink, AppAssets.copyLinkWhite],
                        [
                          vendorController.productDetail?.status == 0
                              ? AppTexts.showProduct
                              : AppTexts.hideProduct,
                          vendorController.productDetail?.status == 0
                              ? AppAssets.eye
                              : AppAssets.eyeCross
                        ],
                        const [AppTexts.deleteProduct, AppAssets.delete]
                      ]
                    : [
                        const [AppTexts.share, AppAssets.share1],
                        const [AppTexts.copyLink, AppAssets.copyLinkWhite],
                      ],
                onSelected: (value) async {
                  if (value == 0) {
                    Uri? profileUrl = await generateDynamicLinkForProduct(
                        vendorController.productDetail!.id!, fromProfile);
                    await shareIndent(
                        vendorController.vendorOrBusinessDetail?.page?.displayName ?? "",
                        "${profileUrl?.toString()}");
                  } else if (value == 1) {
                    Uri? profileUrl = await generateDynamicLinkForProduct(
                        vendorController.productDetail!.id!, fromProfile);
                    FlutterClipboard.copy("${profileUrl?.toString()}").then((value) {
                      Util.showToast("Copied");
                    });
                  } else if (value == 2) {
                    vendorController.hideShowProductRequest(
                        vendorController.productDetail?.id.toString() ?? "0",
                        vendorController.productDetail?.status == 0 ? "1" : "0");
                  } else if (value == 3) {
                    vendorController.deleteProductRequest(vendorController.productDetail?.id ?? 0,
                        isTop: vendorController.productDetail!.isTopProduct == 1 ? true : false);
                  }
                },
              ),
              WidgetSpacer(
                width: 8.w,
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: vendorController.productDetail == null
                ? const ProductDetailShimmer()
                : Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (vendorController.productDetail?.status == 0)
                        MemberRequestWarning(
                          title: AppTexts.thisProductIsSetToHidde,
                          buttonText: AppTexts.show,
                          onTap: () {
                            vendorController.hideShowProductRequest(
                                vendorController.productDetail?.id.toString() ?? "0",
                                vendorController.productDetail?.status == 0 ? "1" : "0");
                          },
                        ),
                      PostMediaWidget(
                        height: 200.h,
                        borderRadious: 0,
                        counterAlignment: Alignment.bottomCenter,
                        postMedia: vendorController.productDetail?.medias ?? [],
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
                                  width: Get.width,
                                  onTap: () {
                                    vendorController.dataAssignmentToUpdateProduct(
                                        vendorController.productDetail!);
                                    Get.toNamed(routeCreateProduct, arguments: true);
                                  },
                                ),
                              )
                            else
                              cartController.checkIfProductExistInCart(
                                          vendorController.productDetail?.id.toString() ?? "") ==
                                      false
                                  ? Padding(
                                      padding: EdgeInsets.symmetric(vertical: 16.h),
                                      child: MainButton(
                                        title: AppTexts.addToCart,
                                        isIconLeft: true,
                                        width: Get.width,
                                        icon: AppAssets.add,
                                        isActive: true,
                                        onTap: () {
                                          ///Todo :- uncomment
                                          cartController.addToCart(
                                              CartProduct(
                                                  vendorController.productDetail?.id.toString() ??
                                                      "",
                                                  vendorController.productDetail!,
                                                  vendorController.productDetail?.price
                                                          .toString() ??
                                                      "0"),
                                              1,
                                              double.parse(vendorController.productDetail?.price
                                                      .toString() ??
                                                  ""));
                                        },
                                      ),
                                    )
                                  : Padding(
                                      padding: EdgeInsets.symmetric(vertical: 16.h),
                                      child: AddToCartButton(
                                        text: cartController.giveProductQuantityFromCart(
                                            vendorController.productDetail?.id.toString() ?? ""),
                                        minusOnTap: () {
                                          ///Todo :- uncomment
                                          cartController.productDecrement(
                                              vendorController.productDetail?.id.toString() ?? "",
                                              false);
                                        },
                                        plusOnTap: () {
                                          ///Todo :- uncomment
                                          cartController.productIncrement(
                                              vendorController.productDetail?.id.toString() ?? "");
                                        },
                                        padding:
                                            EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
                                      ),
                                    ),
                            if (vendorController.productDetail?.isTopProduct == 1)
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
                                "${vendorController.productDetail?.productTitle}",
                                style: AppTextStyle.headingsH5,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "\$${vendorController.productDetail?.price}/",
                                  style: AppTextStyle.headingH6,
                                ),
                                Text(
                                  "1 pcs",
                                  style: AppTextStyle.bodyNormalRegular,
                                )
                              ],
                            ),
                            if (vendorController.productDetail?.subCategory?[0].parentCategory !=
                                null)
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
                                      "${vendorController.productDetail?.subCategory?[0].parentCategory != null ? vendorController.productDetail?.subCategory![0].parentCategory?.title : ''}",
                                      style: AppTextStyle.bodyNormalRegular,
                                    )
                                  ],
                                ),
                              ),
                            if (vendorController.productDetail != null &&
                                vendorController.productDetail?.subCategory != null)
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
                                      vendorController.productDetail?.subCategory![0].title ?? '',
                                      style: AppTextStyle.bodyNormalRegular,
                                    )
                                  ],
                                ),
                              ),
                            if (vendorController.productDetail?.description != null)
                              Padding(
                                padding: EdgeInsets.only(top: 16.h),
                                child: GeneralExpandableText(
                                    max: "${vendorController.productDetail?.description}".length >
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
                                      ///Todo :- uncomment
                                      vendorController.updateDescriptionSeeLess(false);

                                      ///TODO of see less on product details
                                    },
                                    text: "${vendorController.productDetail?.description}"),
                              ),
                            WidgetSpacer(
                              height: 16.h + MediaQuery.of(context).padding.bottom,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        );
      });
    });
  }
}
