import 'package:cached_network_image/cached_network_image.dart';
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
import 'package:select_elect/screens/components/product_components/common_cart_product.dart';
import 'package:select_elect/screens/components/product_components/empty_cart.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ViewCart extends StatelessWidget {
  const ViewCart({super.key});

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
                      "\$231",
                      style: AppTextStyle.headingsH5,
                    ),
                  ],
                ),
                MainButton(
                  title: AppTexts.continueText,
                  isActive: true,
                  onTap: () {
                    Get.toNamed(routeSendInquiry);

                    ///TODO of Continue
                  },
                ),
              ],
            ),
          ),
        ),
        appBar: customAppBar(
          showBackButton: true,
          centerTitle: false,
          title: AppTexts.cart,
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
              child: Text(
                AppTexts.clearAll,
                style: AppTextStyle.bodySmallBold.copyWith(color: AppColors.secondary500),
              ),
            ),
            WidgetSpacer(
              width: 16.w,
            )
          ],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              WidgetSpacer(
                height: 16.h,
              ),

              ///Todo - If Cart is empty
              // EmptyCart(),

              ListView.builder(
                itemCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return CommonCartProduct(
                      imageUrl: "",
                      productHeading: "American Hand Flag",
                      price: "10",
                      count: vendorController.productCounter.value.toString(),
                      deleteOnTap: () {
                        /// Todo Cart- Product Delete
                      },
                      minusOnTap: () {
                        vendorController.productCounterFunction(false);

                        /// Todo Cart- Counter minus
                      },
                      plusOnTap: () {
                        vendorController.productCounterFunction(true);

                        /// Todo Cart- Counter plus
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
