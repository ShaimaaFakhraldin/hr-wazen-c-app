import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/filter_date_field.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/single_container_date.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/two_text_row_widget.dart';
import 'package:hr_wazen/shared/widgets/custom_dropdown_widget.dart';
import 'package:intl/intl.dart';
class TasfyaTabBarWidget extends StatefulWidget {
  const TasfyaTabBarWidget({super.key});

  @override
  State<TasfyaTabBarWidget> createState() => _TasfyaTabBarWidgetState();
}

class _TasfyaTabBarWidgetState extends State<TasfyaTabBarWidget> {
  DateTime? startDate;
  DateTime? endDate;
  String? _selectedItem;
  final dateFormat = DateFormat('dd-MM-yyyy');

  Future<void> _pickDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? startDate ?? DateTime.now()
          : endDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const TwoTextRowWidget(
            firstText: 'وقت الإنشاء',
            secondText: 'إعادة ضبط',
          ),
          const SizedBox(height: AppDimens.pXL,),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => _pickDate(isStart: true),
                  child: FilterDateField(
                    label: "من",
                    date: startDate != null ? dateFormat.format(startDate!) : "اختر التاريخ",
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () => _pickDate(isStart: false),
                  child: FilterDateField(
                    label: "إلى",
                    date: endDate != null ? dateFormat.format(endDate!) : "اختر التاريخ",
                    borderColor:startDate != null && endDate == null ? Colors.redAccent:Colors.grey,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimens.pXL),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              SingleContainerDate(label: "اليوم",onPressed: (){},),
              SingleContainerDate(label: "هذا الأسبوع",onPressed: (){},),
              SingleContainerDate(label: "هذا الشهر",onPressed: (){},),
            ],
          ),
          const SizedBox(height: AppDimens.pXL,),
          const TwoTextRowWidget(
            firstText: 'ترتيب بواسطة',
            secondText: '',
          ),
          const SizedBox(height: AppDimens.pXL,),
          DropdownButtonFormField<String>(
            initialValue: _selectedItem,
            alignment: AlignmentDirectional.topStart,
            enableFeedback: false,
            dropdownColor: AppColors.white,
            decoration: InputDecoration(
              fillColor: AppColors.white.withValues(alpha: 0.2),
              // focusColor: AppColors.lightPrimary,
              //focusedBorder: decoration.enabledBorder,
              disabledBorder: InputBorder.none,
              filled: true,
            ),
            isExpanded: true,
            items: [],
            hint: const Text(
              'من الجديد إلي القديم (الجديد أولاً)',

            ), onChanged: (value) {  },
          ),
           SizedBox(height: AppDimens.pXL,),
          const TwoTextRowWidget(
            firstText: 'حالة الدفع',
            secondText: 'إعادة ضبط',
          ),
          const SizedBox(height: AppDimens.pXL,),
          DropdownButtonFormField<String>(
            initialValue: _selectedItem,
            alignment: AlignmentDirectional.topStart,
            enableFeedback: false,
            dropdownColor: AppColors.white,
            decoration: InputDecoration(
              fillColor: AppColors.white.withValues(alpha: 0.2),
              // focusColor: AppColors.lightPrimary,
              //focusedBorder: decoration.enabledBorder,
              disabledBorder: InputBorder.none,
              filled: true,
            ),
            isExpanded: true,
            items: [],
            hint: const Text(
              'مدفوعة',

            ), onChanged: (value) {  },
          )
        ],
      ),
    );
  }
}
