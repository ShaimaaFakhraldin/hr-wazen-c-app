import 'package:flutter/material.dart';

class HandleWidget extends StatelessWidget {
  const HandleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.30,
      child: Container(
        width: 48,
        height: 6,
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),
    );
  }
}
