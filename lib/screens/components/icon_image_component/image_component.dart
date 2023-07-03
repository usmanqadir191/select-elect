import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

class ImageDisplayComponent extends StatelessWidget {
  final String imagePath;
  final String? type;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit? fit;

  const ImageDisplayComponent(
      {Key? key,
      required this.imagePath,
      this.type,
      this.height,
      this.width,
      this.color,
      this.fit})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (type?.toLowerCase() == "network") {
      return Image.network(
        imagePath,
        height: height,
        width: width,
        color: color,
        fit: fit ?? BoxFit.contain,
      );
    } else if (type?.toLowerCase() == "memory") {
      return Image.memory(
        base64Decode(imagePath),
        height: height,
        width: width,
        color: color,
        fit: fit ?? BoxFit.contain,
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
