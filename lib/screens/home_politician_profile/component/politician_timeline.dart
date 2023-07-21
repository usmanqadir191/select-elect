import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PoliticianTimeLine extends StatelessWidget {
  const PoliticianTimeLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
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
                child: const NewsFeedWidget(
                  title: "Joseph R. Biden",
                ),
              );
            }),
      ),
    );
  }
}
