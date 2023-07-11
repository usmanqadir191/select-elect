import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/utils/util.dart';

class PoliticianProfileImage extends StatelessWidget {
  final String coverImage, profile;
  final bool? fromUserProfile;

  const PoliticianProfileImage({
    super.key,
    required this.coverImage,
    required this.profile,
    this.fromUserProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 160.h,
          margin: EdgeInsets.only(bottom: 50.h),
          child: Image.asset(
            coverImage,
            height: 160.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          bottom: 12.sp,
          left: 145.w,
          child: Stack(
            children: [
              Container(
                height: 100.h,
                width: 100.h,
                margin: fromUserProfile == true ? EdgeInsets.all(4.h) : null,
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.background, width: 1),
                    shape: BoxShape.circle),
                child: ClipOval(
                  child: Image.asset(
                    profile,
                    height: 100.h,
                    width: 100.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (fromUserProfile == true)
                Positioned(
                    bottom: 0.h,
                    right: 0.w,
                    child: CommonIconButton(
                      onTap: () async {
                        List<XFile>? images =
                            await Util.pickImage(source: ImageSource.camera);
                      },
                      svg: AppAssets.camera,
                      boxShape: BoxShape.circle,
                      showBorder: false,
                      iconSize: 10.h,
                      fillColor: AppColors.primary,
                      iconColor: AppColors.white,
                    ))
            ],
          ),
        ),
        if (fromUserProfile == true)
          Positioned(
              bottom: 68.h,
              right: 16.w,
              child: CommonIconButton(
                onTap: () async {
                  List<XFile>? images =
                      await Util.pickImage(source: ImageSource.camera);
                },
                svg: AppAssets.camera,
                boxShape: BoxShape.circle,
                showBorder: false,
                fillColor: AppColors.primary,
                iconColor: AppColors.white,
              ))
      ],
    );
  }
}
