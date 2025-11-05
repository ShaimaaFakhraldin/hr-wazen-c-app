import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class CustomMultiSelectDropdown extends StatefulWidget {
  const CustomMultiSelectDropdown({super.key});

  @override
  State<CustomMultiSelectDropdown> createState() =>
      _CustomMultiSelectDropdownState();
}

class _CustomMultiSelectDropdownState extends State<CustomMultiSelectDropdown> {
  final List<String> _items = [
    'فاتورة مبيعات',
    'إجمالي السند',
    'إجمالي المشتريات',
    'رصيد العميل',
  ];

  List<String> _selectedItems = [];

  @override
  Widget build(BuildContext context) {
    final borderColor = AppColors.lightPrimary.withValues(alpha:AppDimens.a5);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(AppDimens.pL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MultiSelectDialogField<String>(
              backgroundColor: AppColors.tabBarBackground,
              buttonIcon: const Icon(Icons.arrow_drop_down),
              items: _items.map((e) => MultiSelectItem(e, e)).toList(),
              listType: MultiSelectListType.LIST,
              buttonText: const Text(
                'dropdown with multi selection',
                style: TextStyle(fontSize: AppDimens.fL),
              ),
              title: const Text('اختر العناصر'),
              selectedColor: AppColors.lightPrimary,
              confirmText: const Text('تم',style: TextStyle(
                color: AppColors.lightPrimary,
                fontSize: AppDimens.f3XL
              ),),
              cancelText: const Text('إلغاء',style: TextStyle(
                  color: AppColors.lightPrimary,
                  fontSize: AppDimens.f3XL
              ),),
              chipDisplay: MultiSelectChipDisplay.none(),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(AppDimens.rL),
                border: Border.all(color: borderColor, width: 1.2),
              ),
              onConfirm: (values) {
                setState(() {
                  _selectedItems = values;
                });
              },
            ),
            const SizedBox(height: AppDimens.x2s),
            const Divider(),
            const SizedBox(height: AppDimens.x2s),
            Wrap(
              spacing: AppDimens.x5s,
              runSpacing: AppDimens.x5s,
              children: _selectedItems.map((item) {
                return Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: AppDimens.pS,
                      vertical: AppDimens.x5s),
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
                              horizontal: AppDimens.pS),
                          padding:  const EdgeInsets.symmetric(
                              vertical: AppDimens.pS,horizontal: AppDimens.pS),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(7)
                            // shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: AppDimens.f2XL,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                      Text(
                        item,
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
          ],
        ),
      ),
    );
  }
}
