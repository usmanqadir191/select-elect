import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class EditUserAbout extends StatelessWidget {
  const EditUserAbout({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserController>(builder: (userController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppTexts.editAbout,
                style: AppTextStyle.headingsH4.copyWith(fontSize: 32.sp),
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: "",
                  showLabel: false,
                  hintText: "",
                  initialText: userController.userLocalModel.value.about,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    userController.userLocalModel.value.about = value;
                    userController.update();
                  },
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {
                    userController.userLocalModel.value.about = value;
                    userController.update();
                  },
                  maxLines: 6,
                  minLines: 5,
                  filled: false),
              WidgetSpacer(
                height: 24.h,
              ),
              SizedBox(
                width: double.infinity,
                child: MainButton(
                  title: AppTexts.update,
                  isActive: userController.userLocalModel.value.about?.isNotEmpty,
                  titleStyle: AppTextStyle.bodyNormalBold
                      .copyWith(fontSize: 16.sp, color: AppColors.background),
                  onTap: () {
                    closeKeyBoard(context);
                    userController.updateUserVoterProfile(userController.userLocalModel.value);
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
