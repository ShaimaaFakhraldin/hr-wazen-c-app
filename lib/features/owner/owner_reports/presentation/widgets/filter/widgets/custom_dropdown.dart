import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/enum/dropdown_selection_type.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CustomDropdown extends StatefulWidget {
  const CustomDropdown._({
    required this.title,
    required this.itemsMain,
    required this.selectionType,
    super.key,
    this.itemOnConfirm,
    this.itemsOnConfirm,
    this.initialSingleValue,
    this.initialMultiValues,
  });

  factory CustomDropdown.single({
    required String title,
    required List<FilterChooseModel> itemsMain,
    required void Function(FilterChooseModel?) onConfirm,
    FilterChooseModel? initialValue,
    Key? key,
  }) {
    return CustomDropdown._(
      key: key,
      title: title,
      itemsMain: itemsMain,
      selectionType: DropdownSelectionType.single,
      itemOnConfirm: onConfirm,
      initialSingleValue: initialValue,
    );
  }

  factory CustomDropdown.multi({
    required String title,
    required List<FilterChooseModel> itemsMain,
    required void Function(List<FilterChooseModel>) onConfirm,
    List<FilterChooseModel>? initialValues,
    Key? key,
  }) {
    return CustomDropdown._(
      key: key,
      title: title,
      itemsMain: itemsMain,
      selectionType: DropdownSelectionType.multi,
      itemsOnConfirm: onConfirm,
      initialMultiValues: initialValues,
    );
  }

  final String title;
  final List<FilterChooseModel> itemsMain;
  final DropdownSelectionType selectionType;

  final void Function(FilterChooseModel?)? itemOnConfirm;
  final void Function(List<FilterChooseModel>)? itemsOnConfirm;

  final FilterChooseModel? initialSingleValue;
  final List<FilterChooseModel>? initialMultiValues;

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  FilterChooseModel? _singleSelected;
  final List<FilterChooseModel> _multiSelected = [];

  bool get _isSingle => widget.selectionType == DropdownSelectionType.single;

  // =====================
  // INIT
  // =====================
  @override
  void initState() {
    super.initState();
    _setInitialValues();
  }

  @override
  void didUpdateWidget(covariant CustomDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initialSingleValue != widget.initialSingleValue ||
        oldWidget.initialMultiValues != widget.initialMultiValues) {
      _setInitialValues();
    }
  }

  void _setInitialValues() {
    setState(() {
      if (_isSingle) {
        _singleSelected = widget.initialSingleValue;
      } else {
        _multiSelected
          ..clear()
          ..addAll(widget.initialMultiValues ?? []);
      }
    });
  }

  // =====================
  // SINGLE DIALOG
  // =====================
  Future<void> _openSingleDialog() async {
    var tempSelected = _singleSelected;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          title: Text(widget.title),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: widget.itemsMain.length,
              itemBuilder: (_, index) {
                final item = widget.itemsMain[index];
                final isChecked = tempSelected?.id == item.id;

                return CheckboxListTile(
                  value: isChecked,
                  title: Text(item.label),
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (_) {
                    tempSelected = item;
                    (ctx as Element).markNeedsBuild();
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                ctx.l10n.cancel,
                style: TextStyle(color: ctx.primary),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() => _singleSelected = tempSelected);
                widget.itemOnConfirm?.call(_singleSelected);
                Navigator.pop(ctx);
              },
              child: Text(
                ctx.l10n.okButton,
                style: TextStyle(color: ctx.primary),
              ),
            ),
          ],
        );
      },
    );
  }

  // =====================
  // RESET (CLEAR ALL)
  // =====================
  void _reset() {
    setState(() {
      _singleSelected = null;
      _multiSelected.clear();
    });

    if (_isSingle) {
      widget.itemOnConfirm?.call(null);
    } else {
      widget.itemsOnConfirm?.call([]);
    }
  }

  // =====================
  // REMOVE CHIP
  // =====================
  void _removeSingle() {
    setState(() => _singleSelected = null);
    widget.itemOnConfirm?.call(null);
  }

  void _removeMulti(FilterChooseModel item) {
    setState(() {
      _multiSelected.removeWhere((e) => e.id == item.id);
    });
    widget.itemsOnConfirm?.call(List.of(_multiSelected));
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = AppColors.lightPrimary.withValues(alpha: AppDimens.a5);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TwoTextRowWidget(
          firstText: widget.title,
          secondText: context.l10n.resetB,
          onTapSecond: _reset,
        ),
        const SizedBox(height: 12),

        // =====================
        // SINGLE
        // =====================
        if (_isSingle)
          GestureDetector(
            onTap: _openSingleDialog,
            child: Container(
              padding: const EdgeInsets.all(AppDimens.pM),
              decoration: BoxDecoration(
                color: context.adaptiveBgColor,
                borderRadius: BorderRadius.circular(AppDimens.rL),
                border: Border.all(color: context.adaptiveBorderColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _singleSelected?.label ?? context.l10n.selectItemB,
                    style: context.labelMedium,
                  ),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),

        // =====================
        // MULTI
        // =====================
        if (!_isSingle)
          MultiSelectDialogField<FilterChooseModel>(
            dialogHeight: context.screenHeight * .3,
            backgroundColor: context.surface,
            buttonIcon: const Icon(Icons.arrow_drop_down),
            items: widget.itemsMain
                .map((e) => MultiSelectItem(e, e.label))
                .toList(),
            initialValue: _multiSelected,
            listType: MultiSelectListType.LIST,
            selectedColor: AppColors.lightPrimary,
            title: Text(widget.title),
            chipDisplay: MultiSelectChipDisplay.none(),
            decoration: BoxDecoration(
              color: context.adaptiveBgColor,
              borderRadius: BorderRadius.circular(AppDimens.rL),
              border: Border.all(color: context.adaptiveBorderColor),
            ),
            onConfirm: (values) {
              setState(() {
                _multiSelected
                  ..clear()
                  ..addAll(values);
              });
              widget.itemsOnConfirm?.call(values);
            },
          ),

        const SizedBox(height: AppDimens.x2s),

        // =====================
        // CHIPS
        // =====================
        Wrap(
          spacing: AppDimens.x5s,
          children: [
            if (_isSingle && _singleSelected != null)
              _buildChip(
                item: _singleSelected!,
                borderColor: borderColor,
                onRemove: _removeSingle,
              ),
            if (!_isSingle)
              ..._multiSelected.map(
                (e) => _buildChip(
                  item: e,
                  borderColor: borderColor,
                  onRemove: () => _removeMulti(e),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildChip({
    required FilterChooseModel item,
    required Color borderColor,
    required VoidCallback onRemove,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.pS,
        vertical: AppDimens.x5s,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(AppDimens.fXS),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(item.label),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(
              Icons.close,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }
}
