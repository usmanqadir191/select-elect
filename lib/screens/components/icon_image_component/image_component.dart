import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';

class ImageDisplayComponent extends StatelessWidget {
  final String imagePath;
  final String? type;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit? fit;
  final Function()? onTap;

  const ImageDisplayComponent(
      {Key? key,
      required this.imagePath,
      this.type,
      this.height,
      this.width,
      this.color,
      this.fit,
      this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (type?.toLowerCase() == "network") {
      return GestureDetector(
        onTap: onTap,
        child: CustomCachedNetworkImage(
          imgUrl: imagePath,
          height: height ?? 0.0,
          width: width ?? 0.0,
          errorImgColor: color,
          boxFit: fit ?? BoxFit.cover,
        ),
      );
    } else if (type?.toLowerCase() == "memory") {
      return GestureDetector(
        onTap: onTap,
        child: Image.memory(
          base64Decode(imagePath),
          height: height,
          width: width,
          color: color,
          fit: fit ?? BoxFit.contain,
        ),
      );
    } else if (type?.toLowerCase() == "file") {
      return Image.file(
        File(imagePath),
        height: height,
        width: width,
        color: color,
        fit: fit ?? BoxFit.contain,
      );
    } else {
      return Image.asset(
        imagePath,
        height: height,
        width: width,
        color: color,
        fit: fit ?? BoxFit.contain,
      );
    }
  }
}
