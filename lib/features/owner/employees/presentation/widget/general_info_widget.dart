import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/input_fields/empty_value.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';

TextEditingController controller = TextEditingController();
Widget buildGeneralInfoTab(BuildContext context,EmployeeInfoModelDataEmployee? employee){
  return Padding(
    padding: const EdgeInsets.all(19),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputField(
          hint: context.isArabic? employee?.nationalityAr ??'' :employee?.nationalityEn ??'',
          label:context.l10n.nationality,
          controller: controller,
          readOnly: true,
          enableInteractiveSelection: false,
          prefix: Assets.svg.icFlagOfSaud.svg(width: 24,height: 24),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50, // This adds space around the icon
            maxHeight: 50,
          ),
        ),
        const SizedBox(height: 20,),
        InputField(
          hint: formatValue(employee?.phone),
          label:context.l10n.phone,
          controller: controller,
          readOnly: true,
          enableInteractiveSelection: false,
          prefix: Assets.svg.ownerCall.svg(width: 20,height: 20,
            colorFilter: ColorFilter.mode(
             AppColors.black, // The source color
              BlendMode.srcIn, // The blend mode to apply
            ),),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50, // This adds space around the icon
            maxHeight: 50,
          ),
        ),
        const SizedBox(height: 20,),
        InputField(
          hint:formatValue(employee?.residenceNo),
          label: context.l10n.nationalId,
          controller: controller,
          readOnly: true,
          enableInteractiveSelection: false,
          prefix: Assets.svg.card.svg(width: 24,height: 24,colorFilter: ColorFilter.mode(
            AppColors.black, // The source color
            BlendMode.srcIn, // The blend mode to apply
          )),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50, // This adds space around the icon
            maxHeight: 50,
          ),
        ),
        const SizedBox(height: 20,),
        InputField(
          hint: formatValue(employee?.email) ,
          label: context.l10n.email,
          controller: controller,
          readOnly: true,
          enableInteractiveSelection: false,
          prefix: Assets.svg.icMail.svg(width: 24,height: 24,colorFilter: ColorFilter.mode(
            AppColors.black, // The source color
            BlendMode.srcIn, // The blend mode to apply
          )),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50, // This adds space around the icon
            maxHeight: 50,
          ),
        ),
      ],
    ),
  );
}