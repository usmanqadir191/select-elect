import 'package:flutter/material.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/politicians/add_a_politician/custom_issues.dart';
import 'package:select_elect/screens/politicians/add_a_politician/general_issues.dart';
import 'package:select_elect/utils/extra_function.dart';

class PositionOnIssues extends StatelessWidget {
  const PositionOnIssues({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: customAppBar(
        title: AppTexts.positionOnIssues,
        centerTitle: false,
        scrollUnderElevation: 3.0,
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            commonTabBar(
              positionIssues,
            ),
            Expanded(
              child: Container(
                color: AppColors.background,
                child: const TabBarView(
                  children: [
                    PositionOnIssuesGeneral(),
                    PositionIssuesCustoms(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
