import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/screens/components/shimmer/listing_shimmer.dart';

class ListViewShimmer extends StatelessWidget {
  final int? totalItems;

  const ListViewShimmer({super.key, this.totalItems = 4});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: totalItems!,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: const ListingShimmer(),
        );
      },
    );
  }
}
