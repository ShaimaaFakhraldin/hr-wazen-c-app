import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_general_alert_model.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class MultiSelectDropdown extends StatefulWidget {
  const MultiSelectDropdown({
    super.key,
    this.title,
    this.employees, this.onSelectionChanged,
  });

  final String? title;
  final List<GetGeneralAlertModelDataEmployees?>? employees;
  final void Function(List<GetGeneralAlertModelDataEmployees?>)? onSelectionChanged;
  @override
  State<MultiSelectDropdown> createState() => _MultiSelectDropdownState();
}

class _MultiSelectDropdownState extends State<MultiSelectDropdown> {
  /// selected employees
  List<GetGeneralAlertModelDataEmployees> _selectedItems = [];

  @override
  Widget build(BuildContext context) {
    final borderColor =
    AppColors.lightPrimary.withValues(alpha: AppDimens.a5);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// title
        Text(
          widget.title ?? '',
          style: context.labelMedium?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),

        /// dropdown
        MultiSelectDialogField<GetGeneralAlertModelDataEmployees>(
          dialogHeight: context.screenHeight * .3,
          backgroundColor: context.surface,
          buttonIcon: const Icon(Icons.arrow_drop_down),

          /// employees list
          items: widget.employees
              !.whereType<GetGeneralAlertModelDataEmployees>()
              .map(
                (e) => MultiSelectItem<GetGeneralAlertModelDataEmployees>(
              e,
              e.employeeNameAr ?? '',
            ),
          )
              .toList(),

          listType: MultiSelectListType.LIST,
          itemsTextStyle: context.labelMedium,
          buttonText: const Text(
            'حدد موظف',
            style: TextStyle(fontSize: AppDimens.fL),
          ),
          title: Text(
            'اختر العناصر',
            style: context.labelLarge,
          ),
          selectedColor: AppColors.lightPrimary,
          confirmText: const Text(
            'تم',
            style: TextStyle(
              color: AppColors.lightPrimary,
              fontSize: AppDimens.f3XL,
            ),
          ),
          cancelText: const Text(
            'إلغاء',
            style: TextStyle(
              color: AppColors.lightPrimary,
              fontSize: AppDimens.f3XL,
            ),
          ),
          chipDisplay: MultiSelectChipDisplay.none(),
          decoration: BoxDecoration(
            color: context.adaptiveBgColor,
            borderRadius: BorderRadius.circular(AppDimens.rL),
            border: Border.all(
              color: context.adaptiveBorderColor,
              width: 1.2,
            ),
          ),

          /// on confirm
          onConfirm: (values) {
            setState(() {
              _selectedItems = values;
            });
            widget.onSelectionChanged?.call(values);
          },
        ),

        const SizedBox(height: AppDimens.x2s),

        /// selected employees chips
        Wrap(
          spacing: AppDimens.x5s,
          runSpacing: AppDimens.x5s,
          children: _selectedItems.map((item) {
            return Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.pS,
                vertical: AppDimens.x5s,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: borderColor, width: 1.3),
                borderRadius: BorderRadius.circular(AppDimens.fXS),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedItems.remove(item);
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: AppDimens.pS,
                      ),
                      padding: const EdgeInsets.all(AppDimens.pS),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: const Icon(
                        Icons.close,
                        size: AppDimens.f2XL,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                  Text(
                    item.employeeNameAr ?? '',
                    style: const TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: AppDimens.x6s),
        const Divider(color: ThemeColors.multiDropDownColor),
      ],
    );
  }
}
