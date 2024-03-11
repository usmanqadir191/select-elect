import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgDisplayComponent extends StatelessWidget {
  final String iconPath;
  final String? type;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit? boxFit;

  const SvgDisplayComponent(
      {Key? key,
      required this.iconPath,
      this.type,
      this.height,
      this.width,
      this.color,
      this.boxFit})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (type?.toLowerCase() == "svg_network") {
      return SvgPicture.network(
        iconPath,
        width: width,
        height: height,
        color: color,
        fit: boxFit ?? BoxFit.contain,
      );
    } else if (type?.toLowerCase() == "asset") {
      return Image.asset(
        iconPath,
        height: (height ?? 1) * 1.12,
        width: (height ?? 1) * 1.12,
        color: color,
        fit: boxFit ?? BoxFit.contain,
      );
    } else {
      return SvgPicture.asset(
        iconPath,
        height: height,
        width: width,
        color: color,
        fit: boxFit ?? BoxFit.contain,
      );
    }
  }
}
