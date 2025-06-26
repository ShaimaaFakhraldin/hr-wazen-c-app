import 'package:hr_wazen/core/core.dart';
import 'package:logger/logger.dart';

final logger = Logger(
  printer: PrettyPrinter(lineLength: 0),
  filter: ReleaseLogFilter(),
);
