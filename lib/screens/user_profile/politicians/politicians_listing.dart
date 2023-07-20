import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/user_profile/politicians/components/politicians_listing_item.dart';

///politicians listing
///
class PoliticiansListing extends StatelessWidget {
  const PoliticiansListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.0.w,
      ),
      child: Column(
        children: [
          WidgetSpacer(
            height: 12.h,
          ),
          Expanded(
            child: ListView.builder(
                itemCount: 12,
                itemBuilder: (context, index) {
                  return PoliticiansListingItem(
                    title: "Kevin Clan",
                    onPressed: () {},
                    subTitle: index == 0 ? "Pending Approval" : null,
                  );
                }),
          ),

          ///no politician
          ///found widget
          // Expanded(
          //     child: Align(
          //         alignment: Alignment.center,
          //         child: const NoPoliticianExist())),
        ],
      ),
    );
  }
}
