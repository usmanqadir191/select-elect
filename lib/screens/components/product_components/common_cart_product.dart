import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/add_to_card_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonCartProduct extends StatelessWidget {
  final String imageUrl, productHeading, price, count;
  final Function() deleteOnTap, minusOnTap, plusOnTap;
  const CommonCartProduct(
      {super.key,
      required this.imageUrl,
      required this.productHeading,
      required this.price,
      required this.count,
      required this.deleteOnTap,
      required this.minusOnTap,
      required this.plusOnTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.generalTertiary),
          borderRadius: BorderRadius.circular(8.r)),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                margin: EdgeInsets.only(left: 8.w, top: 8.h, bottom: 8.h),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: CachedNetworkImage(
                    imageUrl: imageUrl.contains("http")
                        ? imageUrl
                        : addBaseUrlToImagePath(imageUrl),
                    fit: BoxFit.cover,
                    height: 80.h,
                    width: 80.h,
                    progressIndicatorBuilder: (context, url, downloadProgress) =>
                        Container(
                            color: AppColors.generalPlaceHolder,
                            child: const Center(
                                child: CircularProgressIndicator.adaptive())),
                    errorWidget: (context, url, error) => Image.asset(
                      AppAssets.candidate1,
                      height: 80.h,
                      width: 80.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                  onTap: deleteOnTap, child: SvgPicture.asset(AppAssets.deleteSvgIcon))
            ],
          ),
          WidgetSpacer(
            width: 16.w,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  productHeading,
                  style: AppTextStyle.bodyNormalBold,
                ),
                Text(
                  "\$$price",
                  style: AppTextStyle.bodyNormalRegular,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                AddToCartButton(
                  text: count,
                  minusOnTap: minusOnTap,
                  plusOnTap: plusOnTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
