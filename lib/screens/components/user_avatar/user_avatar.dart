import 'package:flutter/material.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';

class UserAvatar extends StatelessWidget {
  final double? radius;
  final String? imagePath;
  final String? imageType;

  const UserAvatar({Key? key, this.radius, this.imagePath, this.imageType})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return imagePath != null
        ? CircleAvatar(
            radius: radius,
            backgroundColor: AppColors.primary,
            backgroundImage: NetworkImage(imagePath!))
        : CircleAvatar(
            radius: radius,
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.generalPlaceHolder,
            backgroundImage: const AssetImage(AppAssets.candidate));
  }
}
