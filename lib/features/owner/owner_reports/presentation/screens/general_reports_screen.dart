import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/reports_item_widget.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/icon_custom_button.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';

@RoutePage()
class GeneralReportsScreen extends StatelessWidget {
  const GeneralReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.primary,
      body: MainScrollBody(
        header: SecondaryAppbar(
          title: 'تقارير عامة',
          withMore: true,
          moreWidget: InkWell(
            onTap: () {
              _showDialog(context);
            },
            child: Container(
              margin: const EdgeInsetsGeometry.directional(end: 20),
              child: Assets.svg.icCalender.svg(
                colorFilter: ColorFilter.mode(
                  context.onSurface,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
        mainView: Column(
          children: [
            InkWell(
              onTap: () {},
              child: Container(
                margin: const EdgeInsetsGeometry.only(
                  right: 20,
                  left: 20,
                  top: 20,
                ),

                child: SectionTitleContainerHeader(
                  title: 'تقارير عامة',
                  subtitle: 'قائمة من كروت التقارير المتخصصة',
                  widget: IconCustomButton(
                    onTap: () {},
                    svgIconPath: Assets.svg.icSearchIcon.path,
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: 10,
                shrinkWrap: true,
                // physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return const ReportsItemWidget();
                },
              ),
            ),
          ],
        ),
        onRefresh: () async {},
      ),
    );
  }

  void _showDialog(
    BuildContext context,
  ) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          key: UniqueKey(),
          backgroundColor: context.surface,
          title: const Text(
            'Select date ',
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              height: 380,
              width: 300,

              child: DateSelectorWidget(
                selectedDate: DateTime.now(),
                onDateSelected: (date, focusedDay) {},
                lange: context.l10n.localeName,
                events: [],
                eventDateKey: 'startDate',
                eventsColorList: const [
                  Color(0xFFE65100),
                  Color(0xFF3D54AD),
                  Color(0xFF1B5E20),
                  Color(0xFFB71C1C),
                  Color(0xFFCCCCCC),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                context.l10n.cancel,
                style: const TextStyle(),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },

              child: Text(
                'Ok',
              ),
            ),
          ],
        );
      },
    );
  }
}
