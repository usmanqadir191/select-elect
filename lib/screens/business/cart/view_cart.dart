import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/cart_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/product_components/common_cart_product.dart';
import 'package:select_elect/screens/components/product_components/empty_cart.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ViewCart extends StatelessWidget {
  const ViewCart({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(builder: (cartController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        bottomNavigationBar: cartController.myCartList.isNotEmpty
            ? Container(
                padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                decoration: BoxDecoration(color: AppColors.white, boxShadow: [
                  BoxShadow(
                    color: AppColors.primary700.withOpacity(0.16),
                    blurRadius: 24,
                    spreadRadius: 0,
                    offset: const Offset(0, -8),
                  )
                ]),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
                      child: GestureDetector(
                        onTap: () {},
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppTexts.total,
                                  style: AppTextStyle.captionRegular,
                                ),
                                Text(
                                  "\$${cartController.calculateTotalPrice() ?? 0.0}",
                                  style: AppTextStyle.headingsH5
                                      .copyWith(color: AppColors.secondary500),
                                ),
                              ],
                            ),
                            MainButton(
                              title: AppTexts.continueText,
                              isActive: true,
                              onTap: () {
                                cartController.assignValuesToLocalOrderModel();
                                Get.toNamed(routeSendInquiry);

                                ///TODO of Continue
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : const SizedBox(),
        appBar: customAppBar(
          showBackButton: true,
          centerTitle: false,
          title: AppTexts.cart,
          actions: cartController.myCartList.isNotEmpty
              ? [
                  GestureDetector(
                    onTap: () {
                      cartController.clearCart();
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
                      child: Text(
                        AppTexts.clearAll,
                        style: AppTextStyle.bodySmallBold.copyWith(color: AppColors.secondary500),
                      ),
                    ),
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  )
                ]
              : [],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              WidgetSpacer(
                height: 16.h,
              ),

              ///Todo - If Cart is empty
              if (cartController.myCartList.isEmpty)
                const EmptyCart()
              else
                ListView.builder(
                  itemCount: cartController.myCartList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return CommonCartProduct(
                        imageUrl: cartController
                                .myCartList[index].product.productModel.medias?[0].mediaPath ??
                            "",
                        productHeading:
                            cartController.myCartList[index].product.productModel.productTitle ??
                                "",
                        price: "${cartController.myCartList[index].product.productModel.price}",
                        count: cartController.giveProductQuantityFromCart(
                            cartController.myCartList[index].product.id),
                        deleteOnTap: () {
                          ///  Cart- Product Delete
                          cartController.deleteProductFromCart(index);
                        },
                        minusOnTap: () {
                          cartController.productDecrement(
                              cartController.myCartList[index].product.id, true);
                        },
                        plusOnTap: () {
                          cartController
                              .productIncrement(cartController.myCartList[index].product.id);
                        });
                  },
                )
            ],
          ),
        ),
      );
    });
  }
}
