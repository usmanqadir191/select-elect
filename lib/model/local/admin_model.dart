import 'package:select_elect/helpers/app_assets.dart';

class adminData {
  int? id;
  String? name;
  String? images;

  adminData(this.id, this.name, this.images);

  static List<adminData> allAdminData = [
    adminData(1, 'Cory Skinner (You)', AppAssets.userImage),
    adminData(2, 'Emma Watson', AppAssets.userImage),
    adminData(3, 'Lara Croft', AppAssets.userImage),
  ];
}
