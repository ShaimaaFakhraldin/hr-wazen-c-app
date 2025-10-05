enum ReportType {
  attendance,
  permissions,
  holidays,
  finance,
  files,
  overTime,
}

extension ReportTypeExtension on ReportType {
  int get value {
    switch (this) {
      case ReportType.attendance:
        return 1;
      case ReportType.permissions:
        return 2;
      case ReportType.holidays:
        return 3;
      case ReportType.finance:
        return 4;
      case ReportType.overTime:
        return 5;
      case ReportType.files:
        return 6;
    }
  }
}
