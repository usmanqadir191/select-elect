import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_report_type_model.dart';
import 'package:select_elect/model/local/local_report_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommonApiController>(builder: (commonApiController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Form(
            key: commonApiController.issueFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Get.arguments != null
                      ? "Report the ${Get.arguments['reportFrom']}"
                      : "",
                  style: AppTextStyle.headingsH4.copyWith(fontSize: 32.sp),
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                RichText(
                  text: TextSpan(
                    text: 'Tell us why you are reporting ',
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(color: AppColors.generalSecondary),
                    children: <TextSpan>[
                      TextSpan(
                          text: 'Joseph Biden',
                          style: AppTextStyle.bodyNormalBold
                              .copyWith(color: AppColors.generalSecondary)),
                    ],
                  ),
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                CommonDropdownFormField(
                  label: AppTexts.natureOfIssue,
                  isRequired: true,
                  hintText: Text(
                    AppTexts.select,
                    style: AppTextStyle.bodyNormalRegular,
                  ),
                  value: Get.find<AppConfigController>().reportTypes.first,
                  items: Get.find<AppConfigController>()
                      .reportTypes
                      .map((GlobalReportTypeModel item) =>
                          DropdownMenuItem<GlobalReportTypeModel>(
                            value: item,
                            child: Text(
                              item.title!,
                              style: AppTextStyle.bodyNormalRegular,
                            ),
                          ))
                      .toList(),
                  onChanged: (dynamic value) {
                    commonApiController.localReportModel ??= LocalReportModel();
                    commonApiController
                        .localReportModel?.globalReportTypeModel = value;
                    commonApiController.update();
                    return null;
                  },
                  onSaved: (dynamic value) {
                    commonApiController.localReportModel ??= LocalReportModel();
                    commonApiController
                        .localReportModel?.globalReportTypeModel = value;
                    commonApiController.update();
                    return null;
                  },
                  validator: (value) {
                    return simpleValidator(value?.title, null);
                  },
                ),
                if (commonApiController
                            .localReportModel?.globalReportTypeModel !=
                        null &&
                    commonApiController
                            .localReportModel?.globalReportTypeModel?.id ==
                        null)
                  WidgetSpacer(
                    height: 16.h,
                  ),
                if (commonApiController
                            .localReportModel?.globalReportTypeModel !=
                        null &&
                    commonApiController
                            .localReportModel?.globalReportTypeModel?.id ==
                        null)
                  CommonTextFieldNewWithLabel(
                      outerLabelText: '',
                      showLabel: false,
                      hintText: AppTexts.writeYourComplainHere,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        commonApiController.localReportModel ??=
                            LocalReportModel();
                        commonApiController.localReportModel?.reason = value;
                        commonApiController.update();
                      },
                      validator: (value) {
                        return simpleValidator(value, null);
                      },
                      onChanged: (value) {
                        commonApiController.localReportModel ??=
                            LocalReportModel();
                        commonApiController.localReportModel?.reason = value;
                        commonApiController.update();
                      },
                      maxLines: 4,
                      minLines: 4,
                      filled: false),
                WidgetSpacer(
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    title: AppTexts.submit,
                    isActive: true,
                    textColor: AppColors.white,
                    onTap: () async {
                      if (commonApiController.issueFormKey.currentState
                              ?.validate() ??
                          false) {
                        commonApiController.issueFormKey.currentState?.save();
                        GeneralResponseModel? response =
                            await commonApiController.reportRequest(
                                commonApiController.localReportModel!);
                        if (response?.status?.success == true) {
                          Get.toNamed(routeReportSuccess);
                        }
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
