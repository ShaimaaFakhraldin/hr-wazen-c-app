import 'package:awesome_datetime_picker/awesome_datetime_picker.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';

class DateTimePickerDialog extends StatelessWidget {
  const DateTimePickerDialog({
    super.key,
    this.onDateTimeSelected,
    this.initialDate,
  });

  final AwesomeDateTime? initialDate;
  final ValueChanged<AwesomeDateTime>? onDateTimeSelected;

  @override
  Widget build(BuildContext context) {
    AwesomeDateTime? selectedDateTime;

    final textTheme = ThemeTypography.getLocalizedTextTheme();

    final pickerTheme = AwesomeDateTimePickerTheme(
      datePickerTheme: AwesomeDatePickerTheme(
        monthTheme: ItemTheme(
          selectedTextStyle: textTheme.bodyLarge?.copyWith(
            color: ThemeColors.primary,
            fontWeight: FontWeight.w600,
            fontSize: 10,
          ),
          unselectedTextStyle: textTheme.bodyMedium?.copyWith(
            color: ThemeColors.neutral700,
            fontSize: 12,
          ),
        ),
        yearTheme: ItemTheme(
          selectedTextStyle: textTheme.bodyLarge?.copyWith(
            color: ThemeColors.primary,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
          unselectedTextStyle: textTheme.bodyMedium?.copyWith(
            color: ThemeColors.neutral700,
            fontSize: 12,
          ),
        ),
        dayTheme: ItemTheme(
          selectedTextStyle: textTheme.bodyLarge?.copyWith(
            color: ThemeColors.primary,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
          unselectedTextStyle: textTheme.bodyMedium?.copyWith(
            color: ThemeColors.neutral700,
            fontSize: 12,
          ),
        ),
      ),
      timePickerTheme: AwesomeTimePickerTheme(
        hourTheme: ItemTheme(
          selectedTextStyle: textTheme.bodyLarge?.copyWith(
            color: ThemeColors.primary,
            fontWeight: FontWeight.w600,
          ),
          unselectedTextStyle: textTheme.bodyMedium?.copyWith(
            color: ThemeColors.neutral700,
          ),
        ),
        minuteTheme: ItemTheme(
          selectedTextStyle: textTheme.bodyLarge?.copyWith(
            color: ThemeColors.primary,
            fontWeight: FontWeight.w600,
          ),
          unselectedTextStyle: textTheme.bodyMedium?.copyWith(
            color: ThemeColors.neutral700,
          ),
        ),
        ampmTheme: ItemTheme(
          selectedTextStyle: textTheme.bodyLarge?.copyWith(
            color: ThemeColors.secondary,
            fontWeight: FontWeight.w600,
          ),
          unselectedTextStyle: textTheme.bodyMedium?.copyWith(
            color: ThemeColors.neutral700,
          ),
        ),
      ),
    );

    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      backgroundColor: context.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      content: IntrinsicHeight(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                    width: 25,
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        context.l10n.chooseTimeDate,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: ThemeColors.onSurface,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            // Date Time Picker
            Expanded(
              child: AwesomeDateTimePicker(
                initialDateTime: initialDate,
                dateFormat: AwesomeDateFormat.dMMy,
                timeFormat: AwesomeTimeFormat.hm,
                theme: pickerTheme,
                itemHeight: 55,
                itemWidth: 55,
                onChanged: (AwesomeDateTime dateTime) {
                  selectedDateTime = dateTime;
                },
              ),
            ),
            // OK / Cancel Buttons
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      onPressed: () {
                        if (selectedDateTime != null) {
                          onDateTimeSelected?.call(selectedDateTime!);
                        }
                        Navigator.pop(context);
                      },
                      text: context.l10n.okButton,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: PrimaryButton(
                      onPressed: () => Navigator.pop(context),
                      text: context.l10n.cancel,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
