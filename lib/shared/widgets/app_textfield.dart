import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/shared/widgets/custom_image.dart';
import 'package:hr_wazen/shared/widgets/outline_input_border.dart';

Widget appTextField({
  Key? key,
  String? hint,
  String label = "",
  TextInputType keyboardType = TextInputType.text,
  FormFieldValidator<String>? validator,
  Function(String)? onChanged,
  Function(String)? onSubmit,
  bool obscureText = false,
  TextEditingController? controller,
  bool readOnly = false,
  bool iconInTop = false,
  GestureTapCallback? onTap,
  Icon? icon,
  int? maxLength,
  String? initValue,
  bool enable = true,
  bool expands = false,
  String? image,
  Color? imageColor,
  String? obscuringCharacter,
  double? paddingIcon,
  Widget? endSuffix,
  bool enableEdit = false,
  Icon? endIcon,
  String? suffix,
  GestureTapCallback? onSuffixTap,
  int? maxLines,
  bool showCounter = false,
  List<TextInputFormatter>? formatter,
  FocusNode? focusNode,
  Color? iconColor,
  Color? fillColor,
  FloatingLabelBehavior? floatingLabelBehavior,
  bool enableInteractiveSelection = true,
}) {
  if (formatter != null) {
    formatter.add(LengthLimitingTextInputFormatter(maxLength));
  }
  return TextFormField(
    key: key,
    expands: expands,
    maxLines: maxLines,
    initialValue: initValue,
    maxLength: maxLength,
    controller: controller,
    inputFormatters: formatter,
    keyboardType: keyboardType,
    obscuringCharacter: obscuringCharacter ?? '●',
    readOnly: readOnly,
    onTap: onTap,
    focusNode: focusNode,
    enabled: enable,
    textAlignVertical: TextAlignVertical.center,
    enableInteractiveSelection: enableInteractiveSelection,
    onChanged: (value) => onChanged != null ? onChanged(value) : null,
    onFieldSubmitted: (value) => onSubmit != null ? onSubmit(value) : null,
    decoration: InputDecoration(
      alignLabelWithHint: true,
      fillColor: fillColor ?? AppColors.boxBorderGray2.withOpacity(.20),
      filled: true,
      counterText: showCounter ? null : "",
      contentPadding: const EdgeInsets.only(
        top: 22,
        bottom: 8,
        right: 15,
        left: 15,
      ),
      floatingLabelBehavior:
          floatingLabelBehavior ?? FloatingLabelBehavior.auto,
      hintText: hint,
      labelText: focusNode != null ? "" : label,
      labelStyle: TextStyle(
        fontSize: AppDimens.buttonPadding,
        color:
            readOnly
                ? AppColors.hintGray
                : focusNode != null
                ? focusNode.hasFocus
                    ? AppColors.primary
                    : AppColors.hintGray
                : AppColors.hintGray,
      ),
      errorMaxLines: 2,
      // hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
      //   color: AppColors.subTitleBlack,
      //   fontWeight: FontWeight.normal,
      //   fontSize: 13,
      // ),
      enabledBorder: AppOutlineInputBorder(
        color: AppColors.boxBorderGray2,
        isReadOnly: readOnly,
        radius: 12,
      ),
      focusedBorder: AppOutlineInputBorder(isReadOnly: readOnly, radius: 12),
      disabledBorder: AppOutlineInputBorder(
        color: AppColors.boxBorderGray2,
        isReadOnly: readOnly,
        radius: 12,
      ),
      errorBorder: AppOutlineInputBorder(
        color: Colors.red,
        isReadOnly: readOnly,
        radius: 12,
      ),
      focusedErrorBorder: AppOutlineInputBorder(
        color: Colors.red,
        isReadOnly: readOnly,
        radius: 12,
      ),
      errorStyle: const TextStyle(
        fontSize: 12,
        color: AppColors.error,
        overflow: TextOverflow.ellipsis,
      ),
      prefixIcon:
          icon != null || image != null
              ? icon ??
                  (iconInTop
                      ? Container(
                        alignment: Alignment.center,
                        width: 30,
                        padding: EdgeInsets.all(paddingIcon ?? 5),
                        child: appImage(
                          image!,
                          height: 20,
                          width: 20,
                          color: imageColor,
                        ),
                      )
                      : Padding(
                        padding: EdgeInsets.all(paddingIcon ?? 5),
                        child: appImage(image!, height: 10, width: 10),
                      ))
              : null,
      suffix:
          suffix != null
              ? InkWell(
                onTap: onSuffixTap,
                child: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: appImage(suffix, color: AppColors.primaryTextDark),
                ),
              )
              : null,
      suffixIcon:
          endSuffix != null
              ? enableEdit
                  ? InkWell(
                    onTap: onSuffixTap,
                    child: SizedBox(
                      width: 74,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            "edit",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w200,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: endSuffix,
                          ),
                        ],
                      ),
                    ),
                  )
                  : InkWell(
                    onTap: onSuffixTap,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [endSuffix],
                      ),
                    ),
                  )
              : endIcon,
    ),
    validator: validator,
    obscureText: obscureText,
  );
}
