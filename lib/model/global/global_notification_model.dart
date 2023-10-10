class GlobalNotificationModel {
  GlobalNotificationModel({
    this.id,
    this.userId,
    this.modelId,
    this.modelName,
    this.resourceName,
    this.title,
    this.image,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  GlobalNotificationModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    modelId = json['model_id'];
    modelName = json['model_name'];
    resourceName = json['resource_name'];
    title = json['title'];
    image = json['image'];
    description = json['description'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  int? id;
  int? userId;
  int? modelId;
  String? modelName;
  String? resourceName;
  String? title;
  String? image;
  String? description;
  String? status;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['model_id'] = modelId;
    map['model_name'] = modelName;
    map['resource_name'] = resourceName;
    map['title'] = title;
    map['image'] = image;
    map['description'] = description;
    map['status'] = status;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
