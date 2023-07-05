import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_image.dart';

class PoliticianProfile extends StatelessWidget {
  const PoliticianProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
        showBackButton: true,
        actions: [
          SvgPicture.asset(
            AssetNames.compare,
          ),
          SvgPicture.asset(
            AssetNames.search,
          ),
          SvgPicture.asset(
            AssetNames.menu,
          ),
          WidgetSpacer(
            width: 16.w,
          ),
        ],
        // bottom:
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            PoliticianProfileImage(
              coverImage: AssetNames.candidate,
              profile: AssetNames.candidate,
            ),
          ],
        ),
      ),
    );
  }
}
