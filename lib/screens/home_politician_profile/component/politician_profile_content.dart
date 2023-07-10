import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class PoliticianProfileContents extends StatelessWidget {
  final String profileImage;
  final String partyName, politicianName, position, positionDate;
  const PoliticianProfileContents({
    super.key,
    required this.profileImage,
    required this.partyName,
    required this.politicianName,
    required this.position,
    required this.positionDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.primary100,
          borderRadius: BorderRadius.circular(kBorderRadius8)),
      child: Column(
        children: [
          Container(
            height: 100.h,
            width: 100.h,
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.background, width: 2),
                shape: BoxShape.circle),
            child: ClipOval(
              child: Image.asset(
                profileImage,
                height: 100.h,
                width: 100.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Text(
            partyName,
            style: AppTextStyle.bodySmallBold
                .copyWith(fontSize: 12.sp, color: AppColors.primary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            politicianName,
            style: AppTextStyle.headingH6.copyWith(
              fontSize: 20.sp,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            position,
            style: AppTextStyle.bodySmallRegular
                .copyWith(fontSize: 14.sp, color: AppColors.generalSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            positionDate,
            style: AppTextStyle.bodySmallRegular
                .copyWith(fontSize: 14.sp, color: AppColors.generalSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
