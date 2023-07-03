import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgDisplayComponent extends StatelessWidget {
  final String iconPath;
  final String? type;
  final double? height;
  final double? width;
  final Color? color;

  const SvgDisplayComponent(
      {Key? key,
      required this.iconPath,
      this.type,
      this.height,
      this.width,
      this.color})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (type?.toLowerCase() == "svg_network") {
      return SvgPicture.network(iconPath,width: width,height: height,color: color,);
    } else {
      return SvgPicture.asset(iconPath,height: height,width: width,color: color,);
    }
  }
}
