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
    // 1. Prepare the items list
    final items = [
      MultiSelectItem(_selectAllDummy, context.l10n.selectAll),
      ..._pureEmployees.map((e) => MultiSelectItem(e, e.employeeNameAr ?? '')),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        /// title
        Row(
          children: [
            SvgPicture.asset(Assets.svg.notebook.path,width: 20,),
            SizedBox(width: 8,),
            Text(
              widget.title ?? '',
              style: context.labelMedium?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        MultiSelectDialogField<GetGeneralAlertModelDataEmployees>(
          dialogHeight: context.screenHeight * .3,
          backgroundColor: context.surface,
          buttonIcon: const Icon(Icons.arrow_drop_down),
          searchIcon: Icon(Icons.person_search,size: 30,),
          key: _fieldKey,
          items: items,
          buttonText:  Text(
            context.l10n.selectEmployee,
            style: const TextStyle(fontSize: AppDimens.fL, color: Color(0xff666666)),
          ),
          title: Text(
            context.l10n.selectEmployee,
            style: context.labelLarge,
          ),
          selectedColor: AppColors.lightPrimary,
          confirmText:  Text(
            context.l10n.doneButton,
            style: const TextStyle(
              color: AppColors.lightPrimary,
              fontSize: AppDimens.f3XL,
            ),
          ),
          cancelText:  Text(
            context.l10n.cancel,
            style: const TextStyle(
              color: AppColors.lightPrimary,
              fontSize: AppDimens.f3XL,
            ),
          ),
          initialValue: _selectedItems,
         searchable: true,

          // THIS IS THE LIVE ENGINE
          onSelectionChanged: (values) {
            final bool hadSelectAll = _selectedItems.contains(_selectAllDummy);
            final bool hasSelectAllNow = values.contains(_selectAllDummy);

            List<GetGeneralAlertModelDataEmployees> newSelection;

            if (!hadSelectAll && hasSelectAllNow) {
              // User checked "Select All" -> Select everything
              newSelection = [_selectAllDummy, ..._pureEmployees];
            }
            else if (hadSelectAll && !hasSelectAllNow) {
              // User unchecked "Select All" -> Clear everything
              newSelection = [];
            }
            else if (hasSelectAllNow && values.length < items.length) {
              // User manually unchecked a single employee -> Remove "Select All" from selection
              newSelection = List.from(values)..remove(_selectAllDummy);
            }
            else {
              newSelection = values;
            }

            // UPDATE THE STATE
            _selectedItems = newSelection;

            // FORCE THE DIALOG TO RE-RENDER THE CHECKBOXES LIVE
            // Calling didChange updates the internal list of the Dialog
            _fieldKey.currentState?.didChange(newSelection);

            // IMPORTANT: Manually update the 'selected' property of the items
            // inside the open Dialog state to ensure they flip checkmarks immediately.
            for (var item in items) {
              item.selected = newSelection.contains(item.value);
            }
          },

          onConfirm: (values) {
            // Remove dummy from final data
            final results = values.where((e) => e.id != -1).toList();
            widget.onSelectionChanged?.call(results);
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
  }
}