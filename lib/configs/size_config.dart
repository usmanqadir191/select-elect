import 'package:flutter/cupertino.dart';

class SizeConfig {
  static double? screenHeight;
  static double? screenWidth;
  static init(BuildContext context){
    screenHeight = MediaQuery.of(context).size.height;
    screenWidth = MediaQuery.of(context).size.width;
  }
}