import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/politicians_listing_item.dart';

///politicians listing
///
class PoliticiansListing extends StatelessWidget {
  const PoliticiansListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 4.w,
      ),
      child: Column(
        children: [
          WidgetSpacer(
            height: 12.h,
          ),
          Expanded(
            child: ListView.builder(
                itemCount: 3,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemBuilder: (context, index) {
                  return PoliticiansListingItem(
                    imagePath: '',
                    title: "Joseph R. Biden",
                    onPressed: () {
                      Get.toNamed(routeHomePoliticianProfile, arguments: true);
                    },
                    subTitle: index == 0 ? "Pending Approval" : null,
                    isVerified: index == 1 ? true : false,
                  );
                }),
          ),

          ///no politician
          ///found widget
          // const Expanded(
          //     child: Align(
          //         alignment: Alignment.center,
          //         child:  NoPoliticianExist(
          //           title: AppTexts.noPoliticianFound,
          //           subTitle:AppTexts.addPolitician ,
          //         ))),
        ],
      ),
    );
  }
}
