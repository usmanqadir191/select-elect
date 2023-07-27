import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';

class PoliticianTimeLine extends StatelessWidget {
  final bool? fromProfile;

  const PoliticianTimeLine({super.key, this.fromProfile});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 28.h,
      ),
      child: ListView.builder(
          itemCount: 5,
          // physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: NewsFeedWidget(
                title: "Joseph R. Biden",
                fromProfile: fromProfile,
              ),
            );
          }),
    );
  }
}
