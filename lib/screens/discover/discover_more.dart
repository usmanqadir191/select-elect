import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class DiscoverMore extends StatelessWidget {
  const DiscoverMore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
          centerTitle: false,
          title: "Discover Candidates",
          elevation: 4,
          actions: [
            SvgPicture.asset(
              AppAssets.search,
            ),
            WidgetSpacer(
              width: 16.w,
            )
          ]),
      body: SingleChildScrollView(
        child: Column(
          children: [
            WidgetSpacer(
              height: 16.h,
            ),
            Get.arguments['see'] == "organization"
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: ListView.builder(
                      itemCount: 6,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.only(bottom: 12.h),
                          child: const CommonDiscoverCard(
                            isPolitician: true,
                            partyName: "DEMOCRATS",
                            name: "Joe Cunningham",
                            followers: '1.9k',
                            imageUrl:
                                'https://upload.wikimedia.org/wikipedia/commons/thumb/7/75/Joe_Cunningham%2C_Official_Porrtait%2C_116th_Congress.jpg/1200px-Joe_Cunningham%2C_Official_Porrtait%2C_116th_Congress.jpg',
                            errorImage: 'AC',
                            about:
                                "an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009",
                          ),
                        );
                      },
                    ),
                  )
                : Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: ListView.builder(
                      itemCount: 6,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.only(bottom: 12.h),
                          child: const CommonDiscoverCard(
                            isPolitician: false,
                            name: "Joe Cunningham",
                            followers: '1.9k',
                            imageUrl:
                                'https://upload.wikimedia.org/wikipedia/commons/thumb/7/75/Joe_Cunningham%2C_Official_Porrtait%2C_116th_Congress.jpg/1200px-Joe_Cunningham%2C_Official_Porrtait%2C_116th_Congress.jpg',
                            errorImage: 'AC',
                            about:
                                "an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009",
                          ),
                        );
                      },
                    ),
                  )
          ],
        ),
      ),
    );
  }
}
