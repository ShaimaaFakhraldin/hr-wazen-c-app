import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';

typedef MultiFilterItemBuilder<T> = FilterChooseModel Function(T item);

class GenericMultiFilter<T> extends StatelessWidget {
  const GenericMultiFilter({
    required this.title,
    required this.items,
    required this.itemBuilder,
    required this.onChanged,
    this.initialValues = const [],
    this.emptyMessage,
    super.key,
  });

  final String title;
  final List<T> items;
  final List<FilterChooseModel> initialValues;
  final ValueChanged<List<FilterChooseModel>> onChanged;
  final MultiFilterItemBuilder<T> itemBuilder;

  /// Optional override message
  final String? emptyMessage;

  bool get _isEmpty => items.isEmpty;

  List<FilterChooseModel> get _filterItems =>
      items.map(itemBuilder).toList(growable: false);

  void _showEmptyToast(BuildContext context) {
    final message = emptyMessage ?? context.l10n.noItemsAvailable;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isEmpty ? () => _showEmptyToast(context) : null,
      child: AbsorbPointer(
        absorbing: _isEmpty,
        child: CustomDropdown.multi(
          title: title,
          initialValues: initialValues,
          itemsMain: _filterItems,
          onConfirm: onChanged,
        ),
      ),
    );
  }
}
