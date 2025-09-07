import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileImageWidget extends StatelessWidget {
  const ProfileImageWidget({
    required this.userName,
    super.key,
    this.size = 50,
    this.imageUrl,
  });

  final String userName;
  final String? imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    return imageUrl == null || imageUrl!.isEmpty
        ? AvatarFromText(
            text: userName,
            size: size,
          )
        : CachedImage(
            imageUrl: imageUrl!,
            radius: size,
            height: size,
            width: size,
            placeholder: AvatarFromText(
              text: userName,
              size: size,
            ),
          );
  }
}

class AvatarFromText extends StatelessWidget {
  const AvatarFromText({
    required this.text,
    super.key,
    this.size = 64,
  });

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Skeleton.replace(
      replacement: CircleAvatar(
        backgroundColor: context.shimmerColor,
        radius: size / 2,
      ),
      child: CircleAvatar(
        backgroundColor: getColorFromText,
        radius: size / 2,
        child: Text(
          getText,
          style: TextStyle(color: ThemeColors.onPrimary, fontSize: getTextSize),
        ),
      ),
    );
  }

  String get getText => text.isNotEmpty ? text[0].toUpperCase() : '';

  double get getTextSize => size / 2;

  Color get getColorFromText {
    if (text.isEmpty) {
      return const Color(0xff181B20);
    }
    final textCode = text.codeUnits.reduce(
      (previous, current) => previous + current,
    );
    return _colors[textCode % _colors.length];
  }
}

const _colors = [
  Color(0xffAD803E),
  Color(0xffAD3E3E),
  Color(0xff6FAD3E),
  Color(0xffAD3E80),
  Color(0xff3E7EAD),
  Color(0xff3EAD92),
  Color(0xff403EAD),
  Color(0xffAD583E),
  Color(0xff3E5DAD),
  Color(0xff40AD3E),
  Color(0xffAD3EA8),
  Color(0xffAD663E),
  Color(0xff89AD3E),
  Color(0xff3E8BAD),
  Color(0xff6F3EAD),
  Color(0xffABAD3E),
  Color(0xff3EAD71),
  Color(0xff3EA6AD),
];
