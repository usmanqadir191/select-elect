import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/add_to_card_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonProductCard extends StatelessWidget {
  final bool? isPrivate;
  final String name, imageUrl, errorImage;
  final String? price;
  final Function()? onTap;
  final Function()? orderOnTap, minusOnTap, plusOnTap;
  final EdgeInsetsGeometry? margin;
  final bool? isAddToCart;
  final String? quantity;
  final Function()? editProductOnTap;

  const CommonProductCard({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.errorImage,
    this.onTap,
    this.price,
    this.orderOnTap,
    this.margin,
    this.isAddToCart = false,
    this.quantity,
    this.minusOnTap,
    this.plusOnTap,
    this.editProductOnTap,
    this.isPrivate = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 288.h,
        width: 173.w,
        decoration: BoxDecoration(
            border: Border.all(color: AppColors.generalTertiary),
            borderRadius: BorderRadius.circular(kBorderRadius8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(6), topRight: Radius.circular(6)),
              child: CustomCachedNetworkImage(
                imgUrl: imageUrl.contains("http") ? imageUrl : addBaseUrlToImagePath(imageUrl),
                height: 140.h,
                width: double.infinity,
                errorImg: splitFullNameToFirstAndLastName(name),
                boxFit: BoxFit.cover,
                borderRadius: kBorderRadius8,
                imageBorder: BorderRadius.only(
                  topLeft: Radius.circular(kBorderRadius8),
                  topRight: Radius.circular(kBorderRadius8),
                ),
                errorImage: Container(
                  width: double.infinity,
                  height: 140.h,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: AppColors.secondary100),
                  child: Text(
                    splitFullNameToFirstAndLastName(name),
                    textAlign: TextAlign.center,
                    style: AppTextStyle.bodySmallBold.copyWith(
                      fontSize: 60.sp,
                      color: AppColors.secondary500,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 173.w,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style:
                              AppTextStyle.bodyNormalBold.copyWith(color: AppColors.generalPrimary),
                          maxLines: 2,
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          "\$$price",
                          style: AppTextStyle.bodySmallRegular
                              .copyWith(color: AppColors.generalSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            WidgetSpacer(
              height: 14.h,
            ),
            if (isAddToCart == false && isPrivate == false)
              orderOnTap != null
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: MainButton(
                              title: AppTexts.addToCart,
                              icon: AppAssets.add,
                              isIconLeft: true,
                              height: 38.h,
                              isActive: true,
                              titleStyle: AppTextStyle.bodyNormalBold
                                  .copyWith(fontSize: 16.sp, color: AppColors.background),
                              onTap: orderOnTap,
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox()
            else if (isPrivate == false)
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  child: AddToCartButton(
                      text: "$quantity",
                      minusOnTap: minusOnTap ?? () {},
                      plusOnTap: plusOnTap ?? () {}))
            else
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: MainButton(
                        title: AppTexts.editProduct,
                        icon: AppAssets.editPencilWhite,
                        isIconLeft: true,
                        isActive: true,
                        height: 40.h,
                        titleStyle: AppTextStyle.bodyNormalBold
                            .copyWith(fontSize: 16.sp, color: AppColors.background),
                        onTap: editProductOnTap,
                      ),
                    ),
                  ),
                ],
              ),
            WidgetSpacer(
              height: 8.h,
            ),
          ],
        ),
      ),
    );
  }
}
