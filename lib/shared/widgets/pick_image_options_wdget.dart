import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

class PickImageSheetWidget extends StatelessWidget {
  const PickImageSheetWidget({
    required this.onGalleryPressed,
    required this.onCameraPressed,
    super.key,
  });

  final VoidCallback onGalleryPressed;
  final VoidCallback onCameraPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: const Icon(Icons.photo_library_outlined),
          title: Text(context.l10n.english),
          onTap: () {
            onGalleryPressed();
            Navigator.of(context).pop();
          },
        ),
        ListTile(
          leading: const Icon(Icons.camera_alt_outlined),
          title: Text(context.l10n.english),
          onTap: () {
            onCameraPressed();
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
