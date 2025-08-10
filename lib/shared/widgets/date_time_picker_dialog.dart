import 'package:awesome_datetime_picker/awesome_datetime_picker.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';

class DateTimePickerDialog extends StatelessWidget {
  const DateTimePickerDialog({super.key, this.onDateTimeSelected});

  final ValueChanged<AwesomeDateTime>? onDateTimeSelected;

  @override
  Widget build(BuildContext context) {
    AwesomeDateTime? selectedDateTime;

    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      backgroundColor: Colors.white,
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
                  const Text(
                    'اختر التاريخ والوقت',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context), // Use context here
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
                dateFormat: AwesomeDateFormat.dMMy,
                timeFormat: AwesomeTimeFormat.hm,
                theme: const AwesomeDateTimePickerTheme(
                  datePickerTheme: AwesomeDatePickerTheme(
                    monthTheme: ItemTheme(
                      selectedTextStyle: TextStyle(fontSize: 15),
                      unselectedTextStyle: TextStyle(fontSize: 12),
                    ),
                    yearTheme: ItemTheme(
                      selectedTextStyle: TextStyle(fontSize: 15),
                      unselectedTextStyle: TextStyle(fontSize: 12),
                    ),
                    dayTheme: ItemTheme(
                      selectedTextStyle: TextStyle(fontSize: 15),
                      unselectedTextStyle: TextStyle(fontSize: 12),
                    ),
                  ),
                  timePickerTheme: AwesomeTimePickerTheme(
                    minuteTheme: ItemTheme(
                      selectedTextStyle: TextStyle(fontSize: 15),
                      unselectedTextStyle: TextStyle(fontSize: 12),
                    ),
                    hourTheme: ItemTheme(
                      selectedTextStyle: TextStyle(fontSize: 15),
                      unselectedTextStyle: TextStyle(fontSize: 12),
                    ),
                    ampmTheme: ItemTheme(
                      selectedTextStyle: TextStyle(fontSize: 15),
                      unselectedTextStyle: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
                itemHeight: 55,
                itemWidth: 55,
                onChanged: (AwesomeDateTime dateTime) {
                  selectedDateTime = dateTime;
                  print(
                    "----Date time changed : ${dateTime.date.year}/${dateTime.date.month}/${dateTime.date.day} ${dateTime.time.hour}:${dateTime.time.minute}\n",
                  );
                },
              ),
            ),
            // OK Button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      onPressed: () {
                        if (selectedDateTime != null) {
                          onDateTimeSelected?.call(
                            selectedDateTime!,
                          ); // Invoke the callback
                        }
                        Navigator.pop(context); // Close the dialog
                      },
                      text: 'OK',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: PrimaryButton(
                      onPressed: () {
                        Navigator.pop(context); // Close the dialog
                      },
                      text: 'Cancel',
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
