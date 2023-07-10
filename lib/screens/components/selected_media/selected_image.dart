import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/asset_names.dart';

import '../buttons/icon_button.dart';

class ImageSelectedWidget extends StatelessWidget {
  final double? height;
  final double? width;
  final File image;
  final Function()? onTap;

  const ImageSelectedWidget(
      {Key? key, this.height, this.width, required this.image, this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: height ?? 140.h,
          width: width ?? 175.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(kBorderRadius8),
            image: DecorationImage(image: FileImage(image), fit: BoxFit.cover),
          ),
        ),
        CommonIconButton(
          svg: AssetNames.delete,
          borderRadius: kBorderRadius80,
          fillColor: AppColors.statesError100,
          onTap: onTap ??
              () {
                ///TODO of remove selected media from list
              },
        ),
      ],
    );
  }
}
