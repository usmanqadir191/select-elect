import 'package:select_elect/model/global/global_report_type_model.dart';

class LocalReportModel {
  int? reportableId;
  String? reportableType;
  String? reason;
  String? reportedToDetails;
  GlobalReportTypeModel? globalReportTypeModel;

  LocalReportModel(
      {this.reportableId, this.reportableType, this.reason, this.globalReportTypeModel});
}
