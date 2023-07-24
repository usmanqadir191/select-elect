import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';

class SearchPeople extends StatelessWidget {
  const SearchPeople({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 46.h, left: 16.w, right: 16.w),
      child: ListView.builder(
        itemCount: 6,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 12.h),
            child: const CommonDiscoverCard(
              isPolitician: false,
              name: "Rami Sethi",
              followers: '1.9k',
              imageUrl:
                  'https://image.cnbcfm.com/api/v1/image/107228941-1682027700192-_DSC5658.jpg?v=1682427601&w=1920&h=1080',
              errorImage: 'AC',
            ),
          );
        },
      ),
    );
  }
}
