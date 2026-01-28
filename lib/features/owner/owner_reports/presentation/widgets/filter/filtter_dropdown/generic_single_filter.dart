import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';

typedef FilterItemBuilder<T> = FilterChooseModel Function(T item);

class GenericSingleFilter<T> extends StatelessWidget {
  const GenericSingleFilter({
    required this.title,
    required this.items,
    required this.itemBuilder,
    required this.onChanged,
    this.initialValue,
    this.emptyMessage,
    super.key,
  });

  final String title;
  final List<T> items;
  final FilterChooseModel? initialValue;
  final ValueChanged<FilterChooseModel?> onChanged;
  final FilterItemBuilder<T> itemBuilder;

  /// Optional override message
  final String? emptyMessage;

  bool get _isEmpty => items.isEmpty;

  List<FilterChooseModel> get _filterItems =>
      items.map(itemBuilder).toList(growable: false);

  void _showEmptyToast(BuildContext context) {
    final message = emptyMessage ?? context.l10n.noItemsAvailable;

    context.errorToast(message: message);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isEmpty ? () => _showEmptyToast(context) : null,
      child: AbsorbPointer(
        absorbing: _isEmpty,
        child: CustomDropdown.single(
          title: title,
          initialValue: initialValue,
          onConfirm: onChanged,
          itemsMain: _filterItems,
        ),
      ),
    );
  }
}
