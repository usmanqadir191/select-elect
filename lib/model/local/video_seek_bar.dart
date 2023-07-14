class VideoSeekBar {
  Duration? current = const Duration(seconds: 0);
  Duration? buffered = const Duration(seconds: 0);
  Duration? maximum = const Duration(seconds: 0);

  VideoSeekBar({this.current, this.buffered, this.maximum});
}
