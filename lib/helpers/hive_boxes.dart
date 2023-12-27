import 'package:hive_flutter/hive_flutter.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/user_global.dart';

class Boxes {
  static Box<UserGlobal> getUserModel() => Hive.box<UserGlobal>(AppTexts.hiveUserModel);

  static Box getIsLogin() => Hive.box(AppTexts.hiveIsLogin);

  static Box getIsGuest() => Hive.box(AppTexts.hiveIsGuest);

  static Box getToken() => Hive.box(AppTexts.hiveToken);

  static Box getConfig() => Hive.box(AppTexts.appConfig);

  static Box getConfigStates() => Hive.box(AppTexts.appConfigStates);

  static Box getConfigTime() => Hive.box(AppTexts.configGetTime);

  static Box getDiscoverSearches() => Hive.box(AppTexts.discoverSearchBox);

//Current Working Base Url
// static Box getCurrentWorkingUrl() => Hive.box(AppTexts.hiveCurrentWorkingUrl);
}
