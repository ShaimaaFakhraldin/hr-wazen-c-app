import 'package:flutter/material.dart';
import 'package:hr_wazen/shared/project/main_description_widget.dart';

/// A generic dropdown widget that can handle any type of data.
///
/// This widget provides a customizable dropdown interface that can work with
/// any data type T. It includes features like custom item builders, styling
/// options, and accessibility support.
class GenericDropdownWidget<T> extends StatelessWidget {
  const GenericDropdownWidget({
    required this.label,
    required this.currentValue,
    required this.onChanged,
    required this.items,
    this.itemBuilder,
    this.selectedItemBuilder,
    this.dropdownColor,
    this.borderRadius,
    this.icon,
    this.style,
    this.backgroundColor,
    this.textColorOnBackground,
    this.containerBorderRadius,
    this.containerPadding,
    this.labelStyle,
    this.labelIcon,
    this.hint,
    this.isEnabled = true,
    this.showLabel = true,
    this.elevation = 8,
    this.itemHeight,
    this.menuMaxHeight,
    this.alignment = AlignmentDirectional.centerStart,
    super.key, this.borderColor, this.dropdownHeight, this.textColor,
  });

  /// The label text displayed above the dropdown
  final String label;

  /// The currently selected value
  final T? currentValue;

  /// Callback function called when the selection changes
  final void Function(T?) onChanged;

  /// List of items to display in the dropdown
  final List<T> items;

  /// Custom builder for dropdown items
  final Widget Function(T)? itemBuilder;

  /// Custom builder for the selected item display
  final Widget Function(T)? selectedItemBuilder;

  /// Background color of the dropdown menu
  final Color? dropdownColor;

  /// Border radius of the dropdown menu
  final BorderRadius? borderRadius;

  /// Custom icon for the dropdown arrow
  final Widget? icon;

  /// Text style for dropdown items
  final TextStyle? style;

  /// Background color of the container
  final Color? backgroundColor;
  final Color? textColorOnBackground;
  final Color? textColor;
  final Color? borderColor;
  /// Border radius of the container
  final BorderRadius? containerBorderRadius;

  /// Padding inside the container
  final EdgeInsetsGeometry? containerPadding;

  /// Text style for the label
  final TextStyle? labelStyle;

  /// Icon displayed next to the label
  final Widget? labelIcon;

  /// Hint text when no value is selected
  final String? hint;

  /// Whether the dropdown is enabled
  final bool isEnabled;
  final bool showLabel;

  /// Elevation of the dropdown menu
  final int elevation;

  /// Height of each dropdown item
  final double? itemHeight;

  /// Height of each dropdown height
  final double? dropdownHeight;

  /// Maximum height of the dropdown menu
  final double? menuMaxHeight;

  /// Alignment of the dropdown button content
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label section
        if (showLabel) ...[
          Row(
            children: [
              labelIcon ??
                  Icon(
                    Icons.info_outline,
                    color: labelStyle?.color ?? colorScheme.onSurfaceVariant,
                    size: 16,
                  ),
              const SizedBox(width: 4),
              Text(
                label,
                style:
                    labelStyle ??
                    TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 4),
        ],

        // Dropdown container
        MainDescriptionWidget(
          backgroundColor: backgroundColor,
          borderColor: borderColor,
          child: SizedBox(
            height: dropdownHeight,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<T>(
                value: currentValue,
                hint: hint != null
                    ? Text(
                        hint!,
                        style:
                            style?.copyWith(
                              color: colorScheme.onSurfaceVariant.withOpacity(
                                0.6,
                              ),
                            ) ??
                            TextStyle(
                              color: colorScheme.onSurfaceVariant.withOpacity(
                                0.6,
                              ),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                      )
                    : null,
                isDense: true,
                isExpanded: true,
                icon:
                    icon ??
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: textColorOnBackground ?? const Color(0xFF666666),
                      size: 20,
                    ),
                style:
                    style ??
                    TextStyle(
                      color: textColor ?? const Color(0xFF666666),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 1.43,
                    ),
                dropdownColor: dropdownColor ?? colorScheme.surface,
                borderRadius: borderRadius ?? BorderRadius.circular(8),
                elevation: elevation,
                itemHeight: itemHeight,
                menuMaxHeight: menuMaxHeight,
                alignment: alignment,
                items: items.map((T item) {
                  return DropdownMenuItem<T>(
                    value: item,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: itemBuilder != null
                          ? itemBuilder!(item)
                          : Text(
                              item.toString(),
                              style:
                                  style ??
                                  const TextStyle(
                                    color: Color(0xFF666666),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    height: 1.43,
                                  ),
                            ),
                    ),
                  );
                }).toList(),
                onChanged: isEnabled ? onChanged : null,
                selectedItemBuilder: selectedItemBuilder != null
                    ? (BuildContext context) => items.map((T item) {
                        return Align(
                          alignment: alignment,
                          child: selectedItemBuilder!(item),
                        );
                      }).toList()
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
