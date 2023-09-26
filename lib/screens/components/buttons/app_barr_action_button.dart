import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBarActionButton extends StatelessWidget {
  final Function() onTap;
  final String svg;
  final Color? backgroundColor;

  const AppBarActionButton({
    super.key,
    required this.onTap,
    required this.svg,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Material(
        color: backgroundColor,
        shape: const CircleBorder(),
        // clipBehavior: Clip.hardEdge,
        child: SvgPicture.asset(
          svg,
        ),
      ),
    );
  }
}
