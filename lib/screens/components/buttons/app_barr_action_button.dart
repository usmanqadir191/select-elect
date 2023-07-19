import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBarActionButton extends StatelessWidget {
  final Function() onTap;
  final String svg;
  const AppBarActionButton({
    super.key,
    required this.onTap,
    required this.svg,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      // color: Colors.transparent,
      shape: const CircleBorder(),
      // clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: SvgPicture.asset(
          svg,
        ),
      ),
    );
  }
}
