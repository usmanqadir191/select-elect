import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTexts.privacyPolicy,
              style: AppTextStyle.headingsH4.copyWith(fontSize: 28.sp),
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            Text(
              "Please read these privacy policy carefully before using Select&Elect . By accessing or using the App, you agree to be bound by these Terms.",
              style: AppTextStyle.bodySmallRegular,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Text(
              "1. You must be at least 18 years of age or the age of legal majority in your jurisdiction to use the App. If you are using the App on behalf of an organization, you represent and warrant that you have the authority to bind the organization to these Terms.\n\n"
              "2. Your use of the App is also governed by our Privacy Policy. Please review our Privacy Policy to understand how we collect, use, and protect your information.\n\n"
              "3. To access certain features of the App, you may be required to create a user account. You are responsible for maintaining the confidentiality of your account information and for any activity that occurs under your account. You agree to notify us immediately of any unauthorized use of your account.\n\n"
              "4. The App allows candidates to announce their candidacy for political office. You are solely responsible for the accuracy of the information provided in your announcement.Candidate announcements must comply with all local, state, and federal laws and regulations.\n\n"
              "5. We reserve the right to remove or edit any candidacy announcement that violates these Terms.\n\n"
              "6. We reserve the right to terminate or suspend your access to the App without notice for any violation of these Terms.\n\n"
              "7. These Terms are governed by and construed in accordance with the laws of United State of America\n\n",
              style: AppTextStyle.bodySmallRegular,
            )
          ],
        ),
      ),
    );
  }
}
