import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/Report/component/notification_appeal_tile.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';

class NotificationAppealDetails extends StatelessWidget {
  const NotificationAppealDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        child: Column(
          children: [
            ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NotificationAppealTile(
                      showButton: index == 0 ? true : false,
                      heading:
                          index == 0 ? 'Your appeal was declined' : 'You sent the appeal',
                      details: index == 0
                          ? 'The provided information is not enough'
                          : "I was framed for this. There were a lot of bot accounts that mass reported me. You can see my timeline and can see that it follows your community guidelines",
                      date: 'Jun 23 at 3:05 PM',
                    ),
                    const CommonDivider(),
                  ],
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
