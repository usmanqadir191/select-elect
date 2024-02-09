import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/cart_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_cart.dart';
import 'package:select_elect/model/local/add_vendor/product/local_add_product.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/box_shadow.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/job_components/job_filter.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/product_components/common_product_card.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ProductsListing extends StatelessWidget {
  final bool? fromProfile;
  final bool? fromRoute;

  const ProductsListing({super.key, this.fromProfile = false, this.fromRoute = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(builder: (cartController) {
      return GetBuilder<VendorController>(builder: (businessController) {
        return RefreshIndicator(
          onRefresh: () async {
            await businessController.getProductListApi(
                businessId: businessController.vendorOrBusinessDetail!.page!.user!.id!.toString());
          },
          child: Scaffold(
              backgroundColor: fromRoute == true ? AppColors.background : null,
              appBar: fromRoute == true
                  ? customAppBar(title: AppTexts.products, centerTitle: false, actions: [
                      CommonIconButton(
                        svg: AppAssets.search,
                        onTap: () {
                          businessController.getAllCategoryApi();
                          Get.toNamed(routeProductSearch);
                        },
                        showBorder: false,
                      ),
                    ])
                  : null,
              body: Stack(
                children: [
                  ListView(controller: businessController.myProductController, children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WidgetSpacer(height: 16.h),
                        if (fromProfile == true)
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Row(
                              children: [
                                if (businessController.showProduct.value == "all")
                                  JobFilterFilled(
                                      text: AppTexts.all,
                                      isShowIcon: false,
                                      onTap: () {
                                        // businessController.showProduct.value = 0;
                                        // businessController.update();
                                      })
                                else
                                  JobFilter(
                                      text: AppTexts.all,
                                      showIcon: false,
                                      onTap: () {
                                        businessController.showProduct.value = "all";
                                        businessController.update();
                                        businessController.getProductListApi(
                                          businessId: businessController
                                              .vendorOrBusinessDetail?.page?.user?.id
                                              .toString(),
                                        );
                                      }),
                                WidgetSpacer(width: 8.h),
                                if (businessController.showProduct.value == "hidden")
                                  JobFilterFilled(
                                      text: AppTexts.hidden,
                                      isShowIcon: false,
                                      onTap: () {
                                        // businessController.showProduct.value = 0;
                                        // businessController.update();
                                      })
                                else
                                  JobFilter(
                                      text: AppTexts.hidden,
                                      showIcon: false,
                                      onTap: () {
                                        businessController.showProduct.value = "hidden";

                                        ///Enum to be added
                                        businessController.update();
                                        businessController.getProductListApi(
                                          businessId: businessController
                                              .vendorOrBusinessDetail?.page?.user?.id
                                              .toString(),
                                          inActiveProduct: "1",
                                        );
                                      }),
                              ],
                            ),
                          ),
                        if ((businessController.globalProductList?.isEmpty ?? true))
                          WidgetSpacer(height: fromRoute == true ? 230.h : 130.h)
                        else
                          WidgetSpacer(height: 16.h),
                        if ((businessController.globalProductList?.isEmpty ?? true))
                          Center(
                            child: NoDataFound(
                                title: AppTexts.noProductFound,
                                subTitle: fromProfile == true ? AppTexts.tapToAddProducts : ""),
                          ),
                        // WidgetSpacer(height: 12.h), ///TODO commenting top products for the time being
                        // if (businessController.globalTopProductList.isNotEmpty)
                        //   Padding(
                        //     padding: EdgeInsets.symmetric(horizontal: 16.w),
                        //     child: Text(
                        //       AppTexts.top3Products,
                        //       style: AppTextStyle.headingsH5,
                        //     ),
                        //   ),
                        // if (businessController.globalTopProductList.isNotEmpty)
                        //   GridView.builder(
                        //       itemCount: businessController.globalTopProductList.length,
                        //       gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        //           maxCrossAxisExtent: 220.w,
                        //           mainAxisExtent: 288.h,
                        //           mainAxisSpacing: 12.h,
                        //           crossAxisSpacing: 12.w),
                        //       physics: const NeverScrollableScrollPhysics(),
                        //       shrinkWrap: true,
                        //       padding: EdgeInsets.only(
                        //         left: 16.w,
                        //         right: 16.w,
                        //         top: 12.h,
                        //       ),
                        //       itemBuilder: (context, index) {
                        //         return CommonProductCard(
                        //           isPrivate: fromProfile,
                        //           isAddToCart: cartController.checkIfProductExistInCart(
                        //               businessController.globalTopProductList[index].id.toString()),
                        //           name:
                        //               businessController.globalTopProductList[index].productTitle ??
                        //                   "",
                        //           imageUrl: businessController
                        //                   .globalTopProductList[index].medias?[0].mediaPath ??
                        //               "",
                        //           price: "${businessController.globalTopProductList[index].price}",
                        //           errorImage: '',
                        //           quantity: cartController.giveProductQuantityFromCart(
                        //               businessController.globalTopProductList[index].id.toString()),
                        //           onTap: () {
                        //             /// Go To Product Detail Screen
                        //             Get.toNamed(routeProductDetail,
                        //                 arguments: fromProfile ?? false);
                        //             businessController.getProductDetailRequest(
                        //                 businessController.globalTopProductList[index].id ?? 1);
                        //           },
                        //           orderOnTap: () {
                        //             /// Add To Cart Function
                        //             cartController.addToCart(
                        //                 CartProduct(
                        //                     businessController.globalTopProductList[index].id
                        //                         .toString(),
                        //                     businessController.globalTopProductList[index],
                        //                     businessController.globalTopProductList[index].price
                        //                         .toString()),
                        //                 1,
                        //                 double.parse(businessController
                        //                     .globalTopProductList[index].price
                        //                     .toString()));
                        //           },
                        //           plusOnTap: () {
                        //             cartController.productIncrement(
                        //               businessController.globalTopProductList[index].id.toString(),
                        //             );
                        //
                        //             /// Increment To Cart Function
                        //           },
                        //           minusOnTap: () {
                        //             cartController.productDecrement(
                        //                 businessController.globalTopProductList[index].id
                        //                     .toString(),
                        //                 false);
                        //
                        //             /// Decrement To Cart Function
                        //           },
                        //           editProductOnTap: () {
                        //             businessController.dataAssignmentToUpdateProduct(
                        //                 businessController.globalTopProductList[index]);
                        //           },
                        //         );
                        //       }),
                        // WidgetSpacer(height: 6.h),
                        // if (businessController.globalProductList != null &&
                        //     businessController.globalProductList!.isNotEmpty)
                        //   Padding(
                        //     padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                        //     child: Text(
                        //       AppTexts.exploreMore,
                        //       style: AppTextStyle.headingsH5,
                        //     ),
                        //   ),
                        if (businessController.globalProductList != null)
                          if (businessController.globalProductList!.isNotEmpty)
                            GridView.builder(
                                itemCount: businessController.globalProductList?.length ?? 0,
                                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 220.w,
                                    mainAxisExtent: 288.h,
                                    mainAxisSpacing: 12.h,
                                    crossAxisSpacing: 12.w),
                                physics: const ScrollPhysics(),
                                shrinkWrap: true,
                                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 70.h),
                                itemBuilder: (context, index) {
                                  return CommonProductCard(
                                    isPrivate: fromProfile,
                                    isAddToCart: cartController.checkIfProductExistInCart(
                                        businessController.globalProductList?[index].id
                                                .toString() ??
                                            "0"),
                                    name:
                                        businessController.globalProductList?[index].productTitle ??
                                            "",
                                    imageUrl: businessController
                                            .globalProductList?[index].medias?[0].mediaPath ??
                                        "",
                                    price: "${businessController.globalProductList?[index].price}",
                                    errorImage: '',
                                    quantity: cartController.giveProductQuantityFromCart(
                                        businessController.globalProductList?[index].id
                                                .toString() ??
                                            "0"),
                                    onTap: () {
                                      Get.toNamed(routeProductDetail, arguments: fromProfile);
                                      businessController.getProductDetailRequest(
                                          businessController.globalProductList?[index].id ?? 1);
                                    },
                                    minusOnTap: () {
                                      cartController.productDecrement(
                                          businessController.globalProductList?[index].id
                                                  .toString() ??
                                              "0",
                                          false);
                                    },
                                    plusOnTap: () {
                                      cartController.productIncrement(
                                        businessController.globalProductList?[index].id
                                                .toString() ??
                                            "0",
                                      );
                                    },
                                    orderOnTap: () {
                                      /// Add To Cart Function
                                      cartController.addToCart(
                                          CartProduct(
                                              businessController.globalProductList?[index].id
                                                      .toString() ??
                                                  "0",
                                              businessController.globalProductList![index],
                                              businessController.globalProductList?[index].price
                                                      .toString() ??
                                                  "0"),
                                          1,
                                          double.parse(businessController
                                                  .globalProductList?[index].price
                                                  .toString() ??
                                              ""));
                                    },
                                    editProductOnTap: () {
                                      Get.toNamed(routeCreateProduct, arguments: true);
                                      businessController.dataAssignmentToUpdateProduct(
                                          businessController.globalProductList![index]);
                                    },
                                  );
                                })
                      ],
                    )
                  ]),
                  if (fromProfile!)
                    Positioned(
                        bottom: Platform.isIOS ? 38.h : 20.h,
                        left: 0,
                        right: 16.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [
                                CustomBoxShadow.boxShadow(
                                    color: AppColors.primary700.withOpacity(
                                      0.32,
                                    ),
                                    blurRadius: 40,
                                    spreadRadius: 0,
                                    offset: const Offset(0, 12)),
                              ]),
                              child: CommonIconButton(
                                onTap: () {
                                  businessController.localCreateProduct.value = LocalAddProduct();
                                  businessController.categoryController.clear();
                                  businessController.subCategoryController.clear();
                                  Get.toNamed(routeCreateProduct, arguments: false);
                                  businessController.getAllCategoryApi();
                                },
                                svg: AppAssets.add,
                                showBorder: false,
                                boxShape: BoxShape.circle,
                                iconSize: 20.h,
                                padding: EdgeInsets.all(18.h),
                                fillColor: AppColors.primary,
                                iconColor: AppColors.white,
                              ),
                            ),
                          ],
                        ))
                ],
              )),
        );
      });
    });
  }
}
