class ShiftData {
  const ShiftData({
    required this.title,
    required this.time,
    this.isCurrent = false,
  });

  final String title;
  final String time;
  final bool isCurrent;
}
