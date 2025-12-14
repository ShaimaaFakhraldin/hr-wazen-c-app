import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletonizer/skeletonizer.dart';

class DropdownWidget<T> extends StatefulWidget {
  const DropdownWidget({
    required this.items,
    required this.itemToString,
    required this.onChanged,
    required this.hint,
    this.label,
    super.key,
    this.selectedItem,
    this.isLoading = false,
    this.enabled = true,
    this.validator,
  });

  factory DropdownWidget.loading({
    String? hint,
    String? label,
  }) {
    return DropdownWidget(
      items: const [],
      itemToString: (_) => '',
      onChanged: (value) {},
      hint: hint ?? '',
      label: label ?? '',
      isLoading: true,
      enabled: false,
    );
  }

  final List<T> items;
  final T? selectedItem;
  final String Function(T) itemToString;
  final ValueChanged<T?> onChanged;
  final String hint;
  final String? label;
  final bool isLoading;
  final bool enabled;
  final FormFieldValidator<T>? validator;

  @override
  DropdownWidgetState<T> createState() => DropdownWidgetState<T>();
}

class DropdownWidgetState<T> extends State<DropdownWidget<T>> {
  T? _selectedItem;

  @override
  void didUpdateWidget(covariant DropdownWidget<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedItem != oldWidget.selectedItem) {
      setState(() {
        _selectedItem = widget.selectedItem;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _selectedItem = widget.selectedItem;
  }

  @override
  Widget build(BuildContext context) {
    final decoration = context.theme.inputDecorationTheme;
    return Skeletonizer(
      enabled: widget.isLoading,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((widget.label ?? '').isNotEmpty) ...[
            Text(
              widget.label!,
              style: decoration.labelStyle,
            ),
            const SizedBox(
              height: AppDimens.x6s,
            ),
          ],
          DropdownButtonFormField<T>(
            initialValue: _selectedItem,
            alignment: AlignmentDirectional.topStart,
            enableFeedback: false,
            dropdownColor: Theme.of(context).cardColor,
            decoration: InputDecoration(
             // fillColor: AppColors.white.withValues(alpha: 0.2),
              // focusColor: AppColors.lightPrimary,
              focusedBorder: decoration.enabledBorder,
              disabledBorder: InputBorder.none,
              filled: true,
            ),
            isExpanded: true,
            items: widget.items.map((T item) {
              return DropdownMenuItem<T>(
                value: item,
                child: Text(
                  widget.itemToString(item),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: (widget.enabled)
                ? (T? newValue) {
                    setState(() {
                      _selectedItem = newValue;
                    });
                    widget.onChanged(newValue);
                  }
                : null,
            hint: Text(
              widget.hint,
              style: decoration.hintStyle,
            ),
            style: decoration.labelStyle,
            validator: widget.validator,
          ),
        ],
      ),
    );
  }
}
