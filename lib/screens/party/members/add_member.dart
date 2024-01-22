import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/member_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_switch.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddNewMember extends StatelessWidget {
  AddNewMember({super.key});
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<MemberController>(builder: (memberController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.addMember,
                  style: AppTextStyle.headingsH5,
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                // Container( /// TODO Commenting the status section from add admin on behave of the Wasim
                //   padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                //   decoration: BoxDecoration(
                //     color: AppColors.primary100,
                //     borderRadius: BorderRadius.circular(8.r),
                //   ),
                //   child: Row(
                //     children: [
                //       Expanded(
                //         child: Column(
                //           crossAxisAlignment: CrossAxisAlignment.start,
                //           children: [
                //             Text(
                //               "${AppTexts.status}: Active",
                //               style: AppTextStyle.bodyNormalBold,
                //             ),
                //             Text(
                //               AppTexts.anInActiveMemberCannotAccess,
                //               style: AppTextStyle.bodySmallRegular
                //                   .copyWith(color: AppColors.generalSecondary),
                //             ),
                //           ],
                //         ),
                //       ),
                //       Container(
                //         height: 40.h,
                //         decoration: BoxDecoration(
                //             color: memberController.isMemberActive.isTrue
                //                 ? AppColors.primary
                //                 : AppColors.white,
                //             //color: AppColors.white,
                //             border: Border.all(
                //                 //  color: AppColors.white,
                //                 color: memberController.isMemberActive.isTrue
                //                     ? AppColors.primary
                //                     : AppColors.generalTertiary,
                //                 width: 1),
                //             borderRadius: BorderRadius.circular(100.r)),
                //         child: CustomSwitch(
                //             value: memberController.isMemberActive.value,
                //             onChanged: (value) {
                //               memberController.updateIsMemberActive(value);
                //             }),
                //       )
                //     ],
                //   ),
                // ),
                // WidgetSpacer(
                //   height: 16.h,
                // ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.email,
                    isRequired: true,
                    hintText: "johndoe@gmail.com",
                    enabled: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      memberController.addUpMemberDetailToLocalModel(value, AddNewMemberEnum.email);
                    },
                    validator: (value) {
                      return emailValidator(value, null);
                    },
                    onChanged: (value) {
                      memberController.addUpMemberDetailToLocalModel(value, AddNewMemberEnum.email);
                      memberController.update();
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.address,
                    isRequired: false,
                    hintText: "Address",
                    enabled: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      memberController.addUpMemberDetailToLocalModel(
                          value, AddNewMemberEnum.address);
                    },
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {
                      memberController.addUpMemberDetailToLocalModel(
                          value, AddNewMemberEnum.address);
                      memberController.update();
                    },
                    filled: false),
                // WidgetSpacer(
                //   height: 16.h,
                // ),
                // CommonTextFieldNewWithLabel(
                //     outerLabelText: AppTexts.designation,
                //     isRequired: false,
                //     hintText: "Designation",
                //     enabled: true,
                //     contentPadding:
                //         EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                //     onSaved: (value) {},
                //     validator: (value) {
                //       return null;
                //     },
                //     onChanged: (value) {},
                //     filled: false),
                WidgetSpacer(
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    title: AppTexts.sendInvite,
                    isActive: true,
                    onTap: () async {
                      closeKeyBoard(context);
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        await memberController.addNewMemberApi(
                            Get.find<PartyController>().myPartyDetails?.page?.id.toString() ?? "");
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
