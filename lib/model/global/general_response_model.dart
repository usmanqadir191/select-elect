class GeneralResponseModel {
  GeneralResponseModel({
    this.status,
    this.error,
    this.data,
  });

  GeneralResponseModel.fromJson(dynamic json) {
    status = json['status'] != null ? Status.fromJson(json['status']) : null;
    status = json['data'];
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v.fromJson(v));
      });
    }
  }

  Status? status;
  List<dynamic>? error;
  Map<String, dynamic>? data;

  GeneralResponseModel copyWith({
    Status? status,
    List<dynamic>? error,
    Map<String, dynamic>? data,
  }) =>
      GeneralResponseModel(
        status: status ?? this.status,
        error: error ?? this.error,
        data: data ?? this.data,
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
