import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/links.dart';

class GeneralResponseModel {
  GeneralResponseModel({
    this.status,
    this.error,
    this.data,
    this.links,
    this.globalPaginationModel,
  });

  GeneralResponseModel.fromJson(dynamic json) {
    status = json['status'] != null
        ? Status.fromJson(json['status'])
        : json['message'] != null && json['errors'] != null
            ? Status(
                success: false,
                message: json['errors'].isNotEmpty
                    ? json['errors'].values.first.first
                    : json['message'])
            : null;
    links = json['links'] != null ? Links.fromJson(json['links']) : null;
    globalPaginationModel = json['meta'] != null
        ? GlobalPaginationModel.fromJson(json['meta'])
        : null;
    data = json['data'];
    if (json.containsKey("error") &&
        json['error'] != null &&
        json['error'].runtimeType == List) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v.fromJson(v));
      });
    }
  }

  Status? status;
  List<dynamic>? error;
  dynamic data;
  Links? links;
  GlobalPaginationModel? globalPaginationModel;

  GeneralResponseModel copyWith({
    Status? status,
    List<dynamic>? error,
    dynamic data,
    Links? links,
    GlobalPaginationModel? globalPaginationModel,
  }) =>
      GeneralResponseModel(
        status: status ?? this.status,
        error: error ?? this.error,
        data: data ?? this.data,
        links: links ?? this.links,
        globalPaginationModel:
            globalPaginationModel ?? this.globalPaginationModel,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (status != null) {
      map['status'] = status?.toJson();
    }
    if (error != null) {
      map['error'] = error?.map((v) => v.toJson()).toList();
    }
    map['data'] = data;
    return map;
  }
}

class Status {
  Status({
    this.success,
    this.code,
    this.message,
  });

  Status.fromJson(dynamic json) {
    success = json['success'];
    code = json['code'].toString();
    message = json['message'];
  }

  bool? success;
  String? code;
  String? message;

  Status copyWith({
    bool? success,
    String? code,
    String? message,
  }) =>
      Status(
        success: success ?? this.success,
        code: code ?? this.code,
        message: message ?? this.message,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['code'] = code;
    map['message'] = message;
    return map;
  }
}
