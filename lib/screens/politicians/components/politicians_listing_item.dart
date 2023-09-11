import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_icon.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticiansListingItem extends StatelessWidget {
  final String? imagePath;
  final String? errorImage;
  final String? title;
  final String? subTitle;
  final Function()? onPressed;
  final bool? isVerified, isPending, isImage;

  const PoliticiansListingItem(
      {Key? key,
      this.imagePath,
      this.title,
      this.subTitle,
      this.onPressed,
      this.isVerified,
      this.isPending,
      this.errorImage,
      this.isImage = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
        onTap: onPressed,
        contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 0.h),
        leading: isImage == true
            ? ClipOval(
                child: CommonCacheNetworkLetter(
                  imgUrl: addBaseUrlToImagePath(imagePath),
                  width: 43.h,
                  height: 43.h,
                  errorImg: errorImage,
                  isPending: isPending,
                ),
              )
            : CommonCacheNetworkIcon(
                imgUrl: addBaseUrlToImagePath(imagePath),
                height: 14.h,
                width: 14.h,
                boxFit: BoxFit.contain,
                errorImg: "assets/images/doctor-stethoscope.png",
              ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                title!,
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 16.sp, height: 1.6),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            WidgetSpacer(
              width: 4.w,
            ),
            if (isVerified == true)
              Padding(
                padding: const EdgeInsets.only(top: 3.0),
                child: SvgDisplayComponent(
                  iconPath: AppAssets.verificationBadge,
                  height: 14.h,
                  width: 14.h,
                ),
              )
          ],
        ),
        subtitle: subTitle != null
            ? Text(
                subTitle!,
                style: AppTextStyle.bodySmallRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalSecondary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : null,
        trailing: const SvgDisplayComponent(
          iconPath: AppAssets.arrowForward,
          height: 14,
          width: 7.17,
        ));
  }
}
