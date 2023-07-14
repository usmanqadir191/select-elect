import 'package:flutter/material.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

class MuteUnMuteWidget extends StatelessWidget {
  final bool isMuted;
  final Function()? onChanged;

  const MuteUnMuteWidget({
    Key? key,
    required this.isMuted,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onChanged,
      child: SvgDisplayComponent(
          iconPath: isMuted ? AppAssets.unMute : AppAssets.volumeButton),
    );
  }
}
