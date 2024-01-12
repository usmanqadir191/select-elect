import 'dart:io';

import 'package:select_elect/helpers/enums.dart';

class LocalPostMediaModel {
  MediaTypeEnum? mediaType;
  File? mediaFile;
  String? mediaPath;

  LocalPostMediaModel({this.mediaType = MediaTypeEnum.image, this.mediaFile, this.mediaPath});
}
