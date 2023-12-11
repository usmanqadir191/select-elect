import 'dart:io';

import 'package:select_elect/model/global/global_party_level_model.dart';

class LocalAddEvent {
  String? eventName;
  String? category;
  GlobalPartyLevelModel? partyAffiliation;
  String? location;
  GlobalPartyLevelModel? politicalLevel;
  String? description;
  String? startTime;
  String? endTime;
  String? startDate;
  String? endDate;
  File? coverPhoto;

  LocalAddEvent({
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
  });
}
