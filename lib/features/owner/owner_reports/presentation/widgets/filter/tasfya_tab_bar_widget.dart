import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/widgets/filter_date_field.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/widgets/single_container_date.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/two_text_row_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/alert_department_widget.dart';
import 'package:hr_wazen/shared/widgets/custom_dropdown_widget.dart';
import 'package:intl/intl.dart';
class TasfyaTabBarWidget extends StatefulWidget {
  const TasfyaTabBarWidget({super.key});

  @override
  State<TasfyaTabBarWidget> createState() => _TasfyaTabBarWidgetState();
}

class _TasfyaTabBarWidgetState extends State<TasfyaTabBarWidget> {
  String selectedValue = "من الجديد إلي القديم (الجديد أولاً)";
  final List<String> options = ["من الجديد إلي القديم (الجديد أولاً)", "من القديم إلي الجديد (القديم أولاً)"];
  String selectedPaymentValue = "مدفوعة";
  final List<String> paymentOptions = ["مدفوعة", "غير مدفوعة "];
  String selectedPaymenttype = "نقدي";
  final List<String> paymentType = ["نقدي", "فيزا "];

  DateTime? startDate;
  DateTime? endDate;
  String? lastPicked;

  final dateFormat = DateFormat('dd-MM-yyyy');

  Future<void> _pickDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart
          ? startDate ?? DateTime.now()
          : endDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
          lastPicked = 'start';
        } else {
          endDate = picked;
          lastPicked = 'end';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
      child: Column(
        children: [
          const TwoTextRowWidget(
            firstText: 'وقت الإنشاء',
            secondText: 'إعادة ضبط',
          ),
          const SizedBox(height: AppDimens.pXL,),
          /// calender section
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'من',
                      style: context.labelMedium?.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () => _pickDate(isStart: true),
                      child: FilterDateField(
                        label: "",
                        date: startDate != null
                            ? dateFormat.format(startDate!)
                            : "اختر التاريخ",
                        borderColor: lastPicked == 'start'
                            ? Colors.red
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'إلى',
                      style: context.labelMedium?.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () => _pickDate(isStart: false),
                      child: FilterDateField(
                        label: "",
                        date: endDate != null
                            ? dateFormat.format(endDate!)
                            : "اختر التاريخ",
                        borderColor: lastPicked == 'end'
                            ? Colors.red
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimens.pXL),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              SingleContainerDate(
                label: "اليوم",
                onPressed: () {},
              ),
              SingleContainerDate(
                label: "هذا الأسبوع",
                onPressed: () {},
              ),
              SingleContainerDate(
                label: "هذا الشهر",
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: AppDimens.pXL),
          Divider(
            color: ThemeColors.multiDropDownColor,
          ),
          const SizedBox(height: AppDimens.pXL,),
          CustomDepartmentWidget(
            backgroundColor: context.adaptiveBgColor,
            height: 30,
            iconWidget: Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: context.adaptiveContainerIconColor,
                border: Border.all(color: context.shimmerBase),
                borderRadius: BorderRadius.circular(7),
              ),
              child:  Center(
                child: Icon(
                  Icons.keyboard_arrow_down,
                  size: 20,
                   color:context.onSurface,
                ),
              ),
            ),
           // color: AppColors.grayBackground,
            selectedValue: selectedValue,
            title: 'ترتيب بواسطة',
            onChanged: (value) {
              setState(() {
                selectedValue = value!;
              });
            },
            options: options,
          ),
          SizedBox(height: AppDimens.pXL,),
          Divider(
            color: ThemeColors.multiDropDownColor,
          ),
           SizedBox(height: AppDimens.pXL,),
          const TwoTextRowWidget(
            firstText: 'حالة الدفع',
            secondText: 'إعادة ضبط',
          ),
          CustomDepartmentWidget(
            backgroundColor: context.adaptiveBgColor,
            height: 30,
            iconWidget:Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: context.adaptiveContainerIconColor,
              border: Border.all(color: context.shimmerBase),
              borderRadius: BorderRadius.circular(7),
            ),
              child: Center(
                child: Icon(
                  Icons.keyboard_arrow_down,
                  size: 20,
                  color:context.onSurface,

                ),
              ),
            ),
           // color: AppColors.grayBackground,
            selectedValue: selectedPaymentValue,
            title: '',
            onChanged: (value) {
              setState(() {
                selectedPaymentValue = value!;
              });
            },
            options: paymentOptions,
          ),
          SizedBox(height: AppDimens.pXL,),
          Divider(
            color: ThemeColors.multiDropDownColor,
          ),
          SizedBox(height: AppDimens.pXL,),
          const TwoTextRowWidget(
            firstText: 'طبيعة السداد',
            secondText: 'إعادة ضبط',
          ),
          CustomDepartmentWidget(
            backgroundColor: context.adaptiveBgColor,
            height: 30,
            iconWidget:Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: context.adaptiveContainerIconColor,              border:Border.all(
                  color: context.isDarkMode ?  Colors.white: Colors.transparent
              )  ,
               // border: Border.all(color: context.shimmerBase),
                borderRadius: BorderRadius.circular(7),
              ),
              child: Center(
                child: Icon(
                  Icons.keyboard_arrow_down,
                  size: 20,
                  color:context.onSurface,

                ),
              ),
            ),
         //   color: AppColors.grayBackground,
            selectedValue: selectedPaymenttype,
            title: '',
            onChanged: (value) {
              setState(() {
                selectedPaymenttype = value!;
              });
            },
            options: paymentType,
          ),

        ],
      ),
    );
  }
}
