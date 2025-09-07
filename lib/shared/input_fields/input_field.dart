import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class InputField extends StatefulWidget {
  const InputField({
    super.key,
    this.hint,
    this.fieldKey,
    this.label = '',
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.onSubmit,
    this.obscureText = false,
    this.controller,
    this.readOnly = false,
    this.iconInTop = false,
    this.onTap,
    this.maxLength,
    this.initValue,
    this.enable = true,
    this.enableEdit = true,
    this.suffix,
    this.prefix,
    this.maxLines = 1,
    this.showCounter = false,
    this.formatter,
    this.fillColor,
    this.floatingLabelBehavior,
    this.enableInteractiveSelection = true,
    this.obscuringCharacter = '●',
  });

  final String? hint;
  final Key? fieldKey;
  final String label;
  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmit;
  final bool obscureText;
  final TextEditingController? controller;
  final bool readOnly;
  final bool iconInTop;
  final GestureTapCallback? onTap;
  final int? maxLength;
  final String? initValue;
  final bool enable;
  final bool enableEdit;
  final Widget? suffix;
  final Widget? prefix;
  final int maxLines;
  final bool showCounter;
  final List<TextInputFormatter>? formatter;
  final Color? fillColor;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final bool enableInteractiveSelection;
  final String obscuringCharacter;

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  final FocusNode _focusNode = FocusNode();
  late final ValueNotifier<bool> _isFocused = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => _isFocused.value = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _isFocused.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label.isNotEmpty) ...{
          ValueListenableBuilder<bool>(
            valueListenable: _isFocused,
            builder: (_, isFocused, __) {
              return Text(
                widget.label,
                style: theme.inputDecorationTheme.labelStyle?.copyWith(
                  color: isFocused ? colorScheme.secondary : null,
                ),
              );
            },
          ),
          const SizedBox(height: AppDimens.x6s),
        },
        TextFormField(
          initialValue: widget.initValue,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          controller: widget.controller,
          inputFormatters: widget.formatter,
          keyboardType: widget.keyboardType,
          style: textTheme.bodyLarge?.copyWith(
            color: context.onSurface,
            fontWeight: FontWeight.w400,
          ),
          obscuringCharacter: widget.obscuringCharacter,
          readOnly: widget.readOnly,
          enabled: widget.enable,
          enableInteractiveSelection: widget.enableInteractiveSelection,
          focusNode: _focusNode,
          onTap: widget.onTap,
          onChanged: widget.onChanged,
          onFieldSubmitted: widget.onSubmit,
          obscureText: widget.obscureText,
          decoration:
              InputDecoration(
                hintText: widget.hint,
                fillColor: widget.fillColor,
                filled: widget.fillColor != null,
                prefixIcon: _buildIcon(widget.prefix),
                suffixIcon: _buildIcon(widget.suffix),
                counterText: widget.showCounter ? null : '',
                floatingLabelBehavior:
                    widget.floatingLabelBehavior ?? FloatingLabelBehavior.auto,
              ).applyDefaults(
                theme.inputDecorationTheme.copyWith(
                  fillColor: widget.fillColor,
                ),
              ),
          validator: widget.validator,
        ),
      ],
    );
  }

  Widget? _buildIcon(Widget? currentIcon) {
    if (currentIcon == null) return null;
    return ValueListenableBuilder<bool>(
      valueListenable: _isFocused,
      builder: (_, isFocused, __) {
        return
        ///Todo need to add logic
        // ColorFiltered(
        // colorFilter: ColorFilter.mode(
        //   isFocused ? ThemeColors.secondary : ThemeColors.hintGray,
        //   BlendMode.srcATop,
        // ),
        // child:
        currentIcon;
        // );
      },
    );
  }
}
