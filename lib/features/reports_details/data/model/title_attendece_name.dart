class TitleAttendenceReport {
  const TitleAttendenceReport({
    this.name,
  });
  final String? name;

  TitleAttendenceReport copyWith({
    String? name,
  }) {
    return TitleAttendenceReport(
      name: name ?? this.name,
    );
  }

  @override
  String toString() {
    return 'TitleAttendenceReport( name :$name)';
  }
}

getTitles(){
}