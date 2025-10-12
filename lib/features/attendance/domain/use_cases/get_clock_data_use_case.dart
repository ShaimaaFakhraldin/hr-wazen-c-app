import 'package:hr_wazen/features/attendance/data/models/clock_data.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

@injectable
class GetClockDataUseCase {
  Stream<ClockData> streamClockData(String lang) async* {
    while (true) {
      yield getCurrentClockData(lang);
      await Future<void>.delayed(const Duration(seconds: 1));
    }
  }

  ClockData getCurrentClockData(String language) {
    final now = DateTime.now();

    // Format time
    final timeFormat = DateFormat('hh:mm:ss a', language);
    final formattedTime = timeFormat
        .format(now)
        .replaceAll('AM', 'ص')
        .replaceAll('PM', 'م');

    // Format date
    final dateFormat = DateFormat('d MMMM yyyy', language);
    final formattedDate = dateFormat.format(now);

    // UTC/GMT offset (+2 hours)
    final duration = now.timeZoneOffset;
    final hours = duration.inHours;
    final sign = hours >= 0 ? '+' : '-';
    final utcOffset = 'UTC/GMT $sign${hours.abs()} hours';

    return ClockData(
      formattedTime: formattedTime,
      formattedDate: formattedDate,
      utcOffset: utcOffset,
    );
  }
}
