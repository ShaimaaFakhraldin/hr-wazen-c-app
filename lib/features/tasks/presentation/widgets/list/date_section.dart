import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class DateSection extends StatelessWidget {
  const DateSection({
    required this.data,
    required this.loading,
    super.key,
  });
  final String data;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: ShapeDecoration(
            color: context.primary.withValues(alpha: .05),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7.43),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.x5s),
            child: Assets.svg.icAlert.svg(
              width: AppDimens.f2XL,
              height: AppDimens.f2XL,
              colorFilter: ColorFilter.mode(
                loading ? context.shimmerColor : const Color(0xFFF7B327),
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimens.x5s),
          child: Text(
            data,
            style: context.labelMedium!.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}
