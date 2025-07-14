import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';

class DateDetailesRowWidget extends StatelessWidget {
  const DateDetailesRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Text(
          'June',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        SizedBox(width: 8),
        Text(
          '2025',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        Spacer(),
        Row(
          children: [
            Text(
              'Detailes',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
            // IconButton(
            //   icon: const Icon(
            //     Icons.arrow_downward_outlined,
            //     color: AppColors.primary,
            //     size: 20,
            //   ),
            //   onPressed: () {},
            // ),
          ],
        ),
      ],
    );
  }
}
