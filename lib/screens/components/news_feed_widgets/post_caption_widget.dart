import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class PostCaptionWidget extends StatelessWidget {
  const PostCaptionWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      "We are introducing new construction policies w.e.f 23rd of August 2023, in Ohio",
      style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
    );
  }
}