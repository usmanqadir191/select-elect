import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/utils/extra_function.dart';

class UserAvatar extends StatefulWidget {
  final double? radius;
  final String? imagePath;
  final String? imageType;
  final String? errorText;

  const UserAvatar(
      {Key? key, this.radius, this.imagePath, this.imageType, this.errorText})
      : super(key: key);

  @override
  State<UserAvatar> createState() => _UserAvatarState();
}

class _UserAvatarState extends State<UserAvatar> {
  bool? showText = false;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: widget.radius,
      backgroundColor: AppColors.secondary100,
      foregroundColor: AppColors.secondary100,
      onForegroundImageError: (object, trace) {
        setState(() {
          showText = true;
        });
      },
      foregroundImage: NetworkImage(
          (widget.imagePath?.contains("http") ?? false)
              ? widget.imagePath!
              : addBaseUrlToImagePath(widget.imagePath)),
      child: showText == true
          ? Center(
              child: Padding(
                padding: EdgeInsets.only(
                    bottom: (widget.errorText?.length ?? 0) <= 1 ? 5.h : 3.h),
                child: Text(
                  widget.errorText ?? "",
                  style: AppTextStyle.bodySmallBold.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.secondary500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : null,
    );
    // : CircleAvatar(
    //     radius: radius,
    //     backgroundColor: AppColors.primary,
    //     foregroundColor: AppColors.generalPlaceHolder,
    //     backgroundImage: const AssetImage(AppAssets.candidate));
  }
}
