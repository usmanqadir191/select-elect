import 'dart:developer';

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
  final String? userImagePath;
  final String? userErrorText;
  final bool? showCreatedBy;

  const UserAvatar(
      {Key? key,
      this.radius,
      this.imagePath,
      this.imageType,
      this.errorText,
      this.userImagePath,
      this.userErrorText,
      this.showCreatedBy = false})
      : super(key: key);

  @override
  State<UserAvatar> createState() => _UserAvatarState();
}

class _UserAvatarState extends State<UserAvatar> {
  bool? showText = false;
  bool? showUserText = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 2, right: 2),
          child: CircleAvatar(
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
                          bottom:
                              (widget.errorText?.length ?? 0) <= 1 ? 5.h : 3.h),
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
          ),
        ),
        if ((widget.userImagePath != null || widget.userErrorText != null) &&
            widget.showCreatedBy!)
          Container(
            decoration: const BoxDecoration(
                color: AppColors.white, shape: BoxShape.circle),
            child: Padding(
              padding: const EdgeInsets.all(1.0),
              child: CircleAvatar(
                radius: 10.h,
                backgroundColor: AppColors.statesSuccess100,
                foregroundColor: AppColors.secondary100,
                onForegroundImageError: (object, trace) {
                  setState(() {
                    showUserText = true;
                  });
                },
                foregroundImage: NetworkImage(
                    (widget.userImagePath?.contains("http") ?? false)
                        ? widget.userImagePath!
                        : addBaseUrlToImagePath(widget.userImagePath)),
                child: showUserText == true
                    ? Center(
                        child: Padding(
                          padding: EdgeInsets.only(
                              bottom: (widget.userErrorText?.length ?? 0) <= 1
                                  ? 3.h
                                  : 1.h),
                          child: Text(
                            widget.userErrorText ?? "",
                            style: AppTextStyle.bodySmallBold.copyWith(
                              fontSize: 10.sp,
                              color: AppColors.secondary500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : null,
              ),
            ),
          ),
      ],
    );
  }
}
