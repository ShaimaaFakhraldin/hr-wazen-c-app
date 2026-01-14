String formatValue(dynamic value) {
  if (value == null) return ' ';
  final stringValue = value.toString();
  return stringValue.isEmpty || stringValue == 'null' ? ' ' : stringValue;
}