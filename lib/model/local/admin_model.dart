import 'package:select_elect/helpers/app_assets.dart';

class AdminData {
  int? id;
  String? name;
  String? images;

  AdminData(this.id, this.name, this.images);

  static List<AdminData> allAdminData = [
    AdminData(1, 'Cory Skinner (You)', AppAssets.userImage),
    AdminData(2, 'Emma Watson', AppAssets.userImage),
    AdminData(3, 'Lara Croft', AppAssets.userImage),
  ];
}
