import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/screens/components/profile_media.dart';

class UserMedia extends StatelessWidget {
  const UserMedia({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          mainAxisSpacing: 2.h,
          crossAxisSpacing: 2.w,
          maxCrossAxisExtent: 128.w,
          mainAxisExtent: 128.h),
      itemBuilder: (context, index) {
        return const ProfileMediaWidget();
      },
      itemCount: 7,
    );
  }
}
