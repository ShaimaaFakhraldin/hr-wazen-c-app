import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';

TextEditingController controller = TextEditingController();
Widget buildEmployeeInfoTab(
  BuildContext context,
) {
  return Padding(
    padding: const EdgeInsets.all(19),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputField(
          hint: '',
          label:context.l10n.company,
          controller: controller,
          readOnly: true,
          enableInteractiveSelection: false,
          prefix: Assets.svg.loggo.svg(width: 24,height: 24),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50, // This adds space around the icon
            maxHeight: 50,
          ),
        ),
        const SizedBox(height: 20,),
        InputField(
          hint: '',
          label: context.l10n.employmentNo,
          controller: controller,
          readOnly: true,
          enableInteractiveSelection: false,
          prefix: Assets.svg.personalcard.svg(width: 24,height: 24),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50, // This adds space around the icon
            maxHeight: 50,
          ),
        ),
        const SizedBox(height: 20,),
        InputField(
          hint: '',
          label:context.l10n.employmentType,
          controller: controller,
          readOnly: true,
          enableInteractiveSelection: false,
          prefix: Assets.svg.clock.svg(width: 24,height: 24),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50, // This adds space around the icon
            maxHeight: 50,
          ),
        ),
        const SizedBox(height: 20,),
        InputField(
          hint: '',
          label: context.l10n.salary,
          controller: controller,
          readOnly: true,
          enableInteractiveSelection: false,
          prefix: Assets.svg.icWallet.svg(width: 24,height: 24),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50, // This adds space around the icon
            maxHeight: 50,
          ),
        ),
      ],
    ),
  );
}
