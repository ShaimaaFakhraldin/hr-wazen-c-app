import 'package:flutter/material.dart';
class FilterDateField extends StatelessWidget {

  const FilterDateField({required this.label,
    required this.date, this.borderColor,super.key});
  final String label;
  final String date;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor ?? Colors.grey,width: 5),
        ),
        suffixIcon: const Icon(Icons.calendar_today, size: 20),
      ),
      child: Text(date, textAlign: TextAlign.center),
    );
  }
}
