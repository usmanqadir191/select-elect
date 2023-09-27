import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';

class SearchPost extends StatelessWidget {
  final bool? isGeneral;
  const SearchPost({super.key, this.isGeneral});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 46.h,
      ),
      child: ListView.builder(
          itemCount: 5,
          physics: const ScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: const NewsFeedWidget(),
            );
          }),
    );
  }
}
