class ClockData {
  // e.g. UTC/GMT +2 hours

  const ClockData({
    required this.formattedTime,
    required this.formattedDate,
    required this.utcOffset,
  });

  final String formattedTime; // e.g. 08:55:23 ص
  final String formattedDate; // e.g. 1 يونيو 2026
  final String utcOffset;
}
