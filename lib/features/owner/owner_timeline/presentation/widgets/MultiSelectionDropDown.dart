import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_general_alert_model.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class MultiSelectDropdown extends StatefulWidget {
  const MultiSelectDropdown({
    super.key,
    this.title,
    this.employees,
    this.onSelectionChanged,
  });

  final String? title;
  final List<GetGeneralAlertModelDataEmployees?>? employees;
  final void Function(List<GetGeneralAlertModelDataEmployees>)? onSelectionChanged;

  @override
  State<MultiSelectDropdown> createState() => _MultiSelectDropdownState();
}


class _MultiSelectDropdownState extends State<MultiSelectDropdown> {
  List<GetGeneralAlertModelDataEmployees> _selectedItems = [];

  // Use the GlobalKey to access the FormFieldState
  final GlobalKey<FormFieldState<List<GetGeneralAlertModelDataEmployees>>> _fieldKey =
  GlobalKey<FormFieldState<List<GetGeneralAlertModelDataEmployees>>>();

  // Create a unique Dummy for 'Select All'
  final _selectAllDummy = const GetGeneralAlertModelDataEmployees(
    id: -1,
    employeeNameAr: "Select All",
  );

  List<GetGeneralAlertModelDataEmployees> get _pureEmployees =>
      widget.employees?.whereType<GetGeneralAlertModelDataEmployees>().toList() ?? [];

  @override
  Widget build(BuildContext context) {
    // 1. Move items logic here to ensure they are stable
    final items = [
      MultiSelectItem(_selectAllDummy, context.l10n.selectAll),
      ..._pureEmployees.map((e) {
        final item = MultiSelectItem(e, e.employeeNameAr ?? '');
        item.selected = _selectedItems.contains(e);
        return item;
      }),
    ];

    // 2. Logic for the text MUST be accessible to the whole build method
    final selectedRealEmployees = _selectedItems.where((e) => e.id != -1).toList();
    String buttonDisplay;
    if (selectedRealEmployees.isEmpty) {
      buttonDisplay = context.l10n.pleaseSelectEmployees;
    } else if (selectedRealEmployees.length <= 2) {
      buttonDisplay = selectedRealEmployees.map((e) => e.employeeNameAr).join(', ');
    } else {
      final firstTwo = selectedRealEmployees.take(1).map((e) => e.employeeNameAr).join(', ');
      final othersCount = selectedRealEmployees.length - 1;
      buttonDisplay = '$firstTwo +$othersCount';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(Assets.svg.notebook.path, width: 20),
            const SizedBox(width: 8),
            Text(
              widget.title ?? '',
              style: context.labelMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Use a standard builder to avoid state isolation issues
        MultiSelectDialogField<GetGeneralAlertModelDataEmployees>(
          key: _fieldKey, // This MUST be the GlobalKey defined in your State class
          dialogHeight: context.screenHeight * .3,
          backgroundColor: context.surface,
          buttonIcon: const Icon(Icons.arrow_drop_down),
          searchIcon: const Icon(Icons.person_search, size: 30),
          items: items,
          buttonText: Text(
            buttonDisplay,
            style: const TextStyle(fontSize: AppDimens.fL, color: Color(0xff666666)),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          title: Text(context.l10n.selectEmployee, style: context.labelLarge),
          selectedColor: AppColors.lightPrimary,
          confirmText: Text(context.l10n.doneButton, style: const TextStyle(color: AppColors.lightPrimary, fontSize: AppDimens.f3XL)),
          cancelText: Text(context.l10n.cancel, style: const TextStyle(color: AppColors.lightPrimary, fontSize: AppDimens.f3XL)),
          initialValue: _selectedItems,
          searchable: true,
          onSelectionChanged: (values) {
            final bool hadSelectAll = _selectedItems.contains(_selectAllDummy);
            final bool hasSelectAllNow = values.contains(_selectAllDummy);

            List<GetGeneralAlertModelDataEmployees> newSelection;
            if (!hadSelectAll && hasSelectAllNow) {
              newSelection = [_selectAllDummy, ..._pureEmployees];
            } else if (hadSelectAll && !hasSelectAllNow) {
              newSelection = [];
            } else {
              newSelection = values;
            }

            // Use the main setState to update the button text IMMEDIATELY
            setState(() {
              _selectedItems = newSelection;
            });

            // Sync the field internal state
            _fieldKey.currentState?.didChange(newSelection);
            for (var item in items) {
              item.selected = newSelection.contains(item.value);
            }
          },
          onConfirm: (values) {
            final finalResults = _selectedItems.where((e) => e.id != -1).toList();
            widget.onSelectionChanged?.call(finalResults);
            // Focus fix: Ensure keyboard is closed to prevent scroll jumps
            FocusScope.of(context).unfocus();
          },
          chipDisplay: MultiSelectChipDisplay.none(),
          decoration: BoxDecoration(
            color: context.adaptiveBgColor,
            borderRadius: BorderRadius.circular(AppDimens.rL),
            border: Border.all(color: context.adaptiveBorderColor, width: 1.2),
          ),
        ),
      ],
    );
  }}