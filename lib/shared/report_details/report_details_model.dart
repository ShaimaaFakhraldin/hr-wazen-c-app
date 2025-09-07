import 'package:flutter/material.dart';

/// Model representing a user with avatar information
class ReportDetailsModel {
  final DateTime date;
  final String label;
  final String? value;
  final int type;

  const ReportDetailsModel({
    required this.date,
    required this.label,
    this.value,
    required this.type,
  });

  /// Create a copy of this user with updated fields
  ReportDetailsModel copyWith({
    DateTime? date,
    String? label,
    String? value,
    int? type,
  }) {
    return ReportDetailsModel(
      date: date ?? this.date,
      label: label ?? this.label,
      value: value ?? this.value,
      type: type ?? this.type,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ReportDetailsModel &&
        other.date == date &&
        other.label == label &&
        other.value == value &&
        other.type == type;
  }

  @override
  int get hashCode {
    return date.hashCode ^ label.hashCode ^ value.hashCode ^ type.hashCode;
  }

  @override
  String toString() {
    return 'ReportDetailsModel(date: $date, label: $label, value: $value,'
        ' type: $type)';
  }
}
