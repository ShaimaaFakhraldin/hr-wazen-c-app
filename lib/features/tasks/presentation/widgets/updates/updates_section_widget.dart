import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';

class UpdatesSectionWidget extends StatelessWidget {
  const UpdatesSectionWidget({
    required this.updates,
    super.key,
  });

  final List<UpdateModel> updates;
  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.topCenter,
      child: updates.isEmpty
          ? const Center(
              child: Text(
                'لا توجد تحديثات',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.secondaryText,
                  fontFamily: 'Bahij TheSansArabic',
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: updates.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                return ExpandableUpdateItem(
                  update: updates[index],
                  index: index,
                );
              },
            ),
    );
  }
}
