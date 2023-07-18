import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:flutter/material.dart';

class SeekBarWidget extends StatelessWidget {
  final Duration buffered;
  final Duration maximum;
  final Duration currentValue;
  final Color? activeColor;
  final Color? inActiveColor;
  final Function(Duration value)? onChanged;

  const SeekBarWidget(
      {Key? key,
      required this.buffered,
      required this.maximum,
      required this.currentValue,
      this.onChanged,
      this.activeColor,
      this.inActiveColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProgressBar(
      progress: currentValue,
      buffered: buffered,
      total: maximum,
      progressBarColor: Colors.red,
      baseBarColor: Colors.white.withOpacity(0.24),
      bufferedBarColor: Colors.white.withOpacity(0.24),
      thumbColor: Colors.white,
      barHeight: 3.0,
      thumbRadius: 5.0,
      timeLabelType: TimeLabelType.remainingTime,
      onSeek: onChanged,
    );
  }
}
