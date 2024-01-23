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
    entityId = json['entity_id'];
    entityName = json['entity_name'];
    modelName = json['model_name'];
    resourceName = json['resource_name'];
    volunteerId = json['volunteer_id'];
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
  int? entityId;
  String? entityName;
  String? modelName;
  String? resourceName;
  int? volunteerId;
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
    map['entity_id'] = entityId;
    map['entity_name'] = entityName;
    map['model_name'] = modelName;
    map['resource_name'] = resourceName;
    map['volunteer_id'] = volunteerId;
    map['title'] = title;
    map['image'] = image;
    map['description'] = description;
    map['status'] = status;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
