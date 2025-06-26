import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class SettingRowWidget extends StatelessWidget {
  const SettingRowWidget({
    required this.onTap,
    required this.title,
    this.leadingPath,
    this.isArrow = true,
    this.value = false,
    super.key,
  });

  final VoidCallback onTap;
  final bool? isArrow;
  final bool value;
  final String title;
  final String? leadingPath;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: AppDimens.highSettingRow,
        width: double.infinity,
        child: Row(
          children: [
            if (leadingPath != null)
              SizedBox(
                height: AppDimens.settingImageSize,
                width: AppDimens.settingImageSize,
                child: SvgPicture.asset(
                  leadingPath!,
                  height: AppDimens.settingImageSize,
                  width: AppDimens.settingImageSize,
                ),
              ),
            const SizedBox(width: AppDimens.x4s),
            Expanded(child: Text(title, style: context.labelLarge)),
            if (isArrow!)
              const Icon(Icons.arrow_forward_ios, size: AppDimens.iconSize)
            else
              IgnorePointer(
                child: CupertinoSwitch(
                  value: value,
                  onChanged: (bool value) {},
                ),
              ),
          ],
        ),
      ),
    );
  }
}
