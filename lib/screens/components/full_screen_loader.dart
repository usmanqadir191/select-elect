import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';

class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      color: AppColors.generalPrimary.withOpacity(0.12),
      child: Center(
        child: Container(
          height: 100.sp,
          width: 100.sp,
          decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(8.sp)),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

              ]),
        ),
      ),
    );
  }
}
