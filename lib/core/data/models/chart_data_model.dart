import 'dart:ui';

class ChartData {

  const ChartData(this.title, this.value, this.color);
  final String title;
  final double value;
  final Color? color;
}
class TimeSeriesData {
  TimeSeriesData(this.date, this.value);
  final DateTime date;
  final double value;
}