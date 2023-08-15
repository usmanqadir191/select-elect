import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/politicians_listing_item.dart';

class OrganizationsListing extends StatelessWidget {
  const OrganizationsListing({super.key});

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
                    imagePath:
                        'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGh1bWFufGVufDB8fDB8fHww&auto=format&fit=crop&w=800&q=60',
                    title: "Green Party",
                    onPressed: () {
                      Get.toNamed(routeViewPartyScreen, arguments: true);
                      Get.find<PartyController>().updateIsParty(false);
                    },
                    subTitle: "Address",
                    isImage: true,
                    isVerified: index == 1 ? true : false,
                    isPending: index == 0 ? true : false,
                  );
                }),
          ),

          ///no politician
          ///found widget
          // const Expanded(
          //     child: Align(
          //         alignment: Alignment.center,
          //         child: NoPoliticianExist(
          //           title: AppTexts.noPartyFound,
          //           subTitle: AppTexts.addParty,
          //         ))),
        ],
      ),
    );
  }
}
