import 'dart:io';

import 'package:flutter/material.dart';
import 'package:select_elect/model/global/global_category_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';

class LocalAddEvent {
  int? id;
  String? eventName;
  GlobalPartyLevelModel? partyAffiliation;
  String? location;
  GlobalPartyLevelModel? politicalLevel;
  GlobalCategoryModel? category;
  String? description;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  String? startDate;
  String? endDate;
  File? coverPhoto;
  String? coverPhotoURL;
  bool? isUpdate;

  LocalAddEvent({
    this.id,
    this.eventName,
    this.category,
    this.partyAffiliation,
    this.location,
    this.politicalLevel,
    this.description,
    this.startTime,
    this.endTime,
    this.endDate,
    this.startDate,
    this.coverPhoto,
    this.coverPhotoURL,
    this.isUpdate = false,
  });
}
