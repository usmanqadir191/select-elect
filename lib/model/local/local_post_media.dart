import 'dart:io';

import 'package:select_elect/helpers/enums.dart';

class LocalPostMediaModel {
  MediaTypeEnum? mediaType;
  File? mediaFile;

  LocalPostMediaModel({this.mediaType = MediaTypeEnum.image, this.mediaFile});
}
