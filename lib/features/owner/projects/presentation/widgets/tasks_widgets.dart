import 'package:flutter/material.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/finance_container_header.dart';

class TasksWidget extends StatelessWidget {
  const TasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        FinancialContainerHeader(
          title: 'المهام',
          subtitle: 'تعرّف على تفاصيل مشاريع شركتك',
          widget: null,
        ),
      ],
    );
  }
}
