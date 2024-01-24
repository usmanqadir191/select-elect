import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonUserCard extends StatelessWidget {
  final String? partyName;
  final bool isPolitician;
  final String name;
  final String imageUrl;
  final String followers;
  final int? isFollowed;
  final EdgeInsetsGeometry? margin;
  final Function()? onTap, followOnTap;

  const CommonUserCard({
    super.key,
    required this.isPolitician,
    required this.name,
    required this.followers,
    required this.imageUrl,
    this.partyName,
    this.margin,
    this.onTap,
    this.followOnTap,
    this.isFollowed = 0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 240.w,
        decoration: BoxDecoration(
            border: Border.all(color: AppColors.generalTertiary),
            borderRadius: BorderRadius.circular(kBorderRadius8)),
        margin: margin ?? EdgeInsets.only(left: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 8,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6), topRight: Radius.circular(6)),
                child: CustomCachedNetworkImage(
                  imgUrl: imageUrl.contains("http") ? imageUrl : addBaseUrlToImagePath(imageUrl),
                  height: 180.h,
                  width: 240.w,
                  errorImg: splitFullNameToFirstAndLastName(name),
                  boxFit: BoxFit.cover,
                  borderRadius: kBorderRadius8,
                  imageBorder: BorderRadius.only(
                    topLeft: Radius.circular(kBorderRadius8),
                    topRight: Radius.circular(kBorderRadius8),
                  ),
                  errorImage: Container(
                    width: 240.w,
                    height: 180.w,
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
            ),
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isPolitician && partyName != null)
                          Text(
                            partyName ?? "",
                            style: AppTextStyle.captionBold.copyWith(color: AppColors.primary),
                            maxLines: 1,
                          ),
                        Text(
                          name,
                          style:
                              AppTextStyle.bodyNormalBold.copyWith(color: AppColors.generalPrimary),
                          maxLines: 1,
                        ),
                        WidgetSpacer(
                          height: partyName == null ? 4 : 0.h,
                        ),
                        Text(
                          "$followers followers",
                          style: AppTextStyle.bodySmallRegular
                              .copyWith(color: AppColors.generalSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  if (followOnTap != null)
                    WidgetSpacer(
                      height: partyName == null ? 18.h : 16.h,
                    ),
                  if (followOnTap != null)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: MainButton(
                        title: isFollowed == 1 ? AppTexts.unfollow : AppTexts.follow,
                        isActive: true,
                        height: 40.h,
                        width: double.maxFinite,
                        titleStyle: AppTextStyle.bodyNormalBold
                            .copyWith(fontSize: 16.sp, color: AppColors.background),
                        onTap: followOnTap,
                      ),
                    ),
                ],
              ),
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            // SizedBox(
            //   width: 200.w,
            //   child: MainButton(
            //     title: "Follow",
            //     padding: EdgeInsets.symmetric(vertical: 8.h),
            //     onTap: () {},
            //     isActive: true,
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}

// class CommonUCard extends StatelessWidget {
//   final String? partyName;
//   final bool isPolitician;
//   final String name;
//   final String imageUrl;
//   final String followers;
//   final int? isFollowed;
//   final EdgeInsetsGeometry? margin;
//   final Function()? onTap, followOnTap;
//
//   const CommonUCard({
//     super.key,
//     required this.isPolitician,
//     required this.name,
//     required this.followers,
//     required this.imageUrl,
//     this.partyName,
//     this.margin,
//     this.onTap,
//     this.followOnTap,
//     this.isFollowed = 0,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//             border: Border.all(color: AppColors.generalTertiary),
//             borderRadius: BorderRadius.circular(kBorderRadius8)),
//         margin: margin ?? EdgeInsets.only(left: 16.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             ClipRRect(
//               borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(6), topRight: Radius.circular(6)),
//               child: CustomCachedNetworkImage(
//                 imgUrl: imageUrl.contains("http") ? imageUrl : "$imagesBaseUrl$imageUrl",
//                 height: 110.h,
//                 width: 167.w,
//                 errorImg: AppAssets.candidate,
//                 boxFit: BoxFit.cover,
//                 borderRadius: kBorderRadius8,
//                 imageBorder: BorderRadius.only(
//                   topLeft: Radius.circular(kBorderRadius8),
//                   topRight: Radius.circular(kBorderRadius8),
//                 ),
//                 errorImage: Container(
//                   height: 110.h,
//                   width: 167.w,
//                   alignment: Alignment.center,
//                   decoration: const BoxDecoration(color: AppColors.secondary100),
//                   child: Text(
//                     splitFullNameToFirstAndLastName(name),
//                     textAlign: TextAlign.center,
//                     style: AppTextStyle.bodySmallBold.copyWith(
//                       fontSize: 20.sp,
//                       color: AppColors.secondary500,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Container(
//                   width: 100.w,
//                   padding: EdgeInsets.symmetric(horizontal: 12.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       if (isPolitician && partyName != null)
//                         Text(
//                           partyName ?? "",
//                           style:
//                               AppTextStyle.captionBold.copyWith(color: AppColors.primary),
//                           maxLines: 1,
//                         ),
//                       Text(
//                         name,
//                         style: AppTextStyle.bodyNormalBold
//                             .copyWith(color: AppColors.generalPrimary),
//                         maxLines: 1,
//                       ),
//                       WidgetSpacer(
//                         height: partyName == null ? 4 : 0.h,
//                       ),
//                       Text(
//                         "$followers followers",
//                         style: AppTextStyle.bodySmallRegular
//                             .copyWith(color: AppColors.generalSecondary),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             WidgetSpacer(
//               height: partyName == null ? 18.h : 16.h,
//             ),
//             SizedBox(
//               height: 23.h,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 12.w),
//                 child: MainButton(
//                   title: isFollowed == 1 ? AppTexts.unfollow : AppTexts.follow,
//                   isActive: true,
//                   //  padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 6.h),
//                   titleStyle: AppTextStyle.bodyNormalBold
//                       .copyWith(fontSize: 16.sp, color: AppColors.background),
//                   onTap: followOnTap,
//                 ),
//               ),
//             ),
//             WidgetSpacer(
//               height: 8.h,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
