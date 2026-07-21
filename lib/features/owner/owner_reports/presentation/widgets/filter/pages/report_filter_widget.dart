import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/filtter_dropdown/generic_single_filter.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';

class ReportFilterWidget extends StatefulWidget {
  const ReportFilterWidget({super.key, this.onCreate});

  final void Function(
    EnumReportsScreens reportType,
    DateTime fromDate,
    DateTime toDate,
  )?
  onCreate;

  @override
  State<ReportFilterWidget> createState() => _ReportFilterWidgetState();
}

class _ReportFilterWidgetState extends State<ReportFilterWidget> {
  DateTime? startDate;
  DateTime? endDate;
  FilterChooseModel? selectedReportType;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth,
      height: context.screenHeight * 0.53,
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Center(
            child: Text(
              context.l10n.createReport,
              style: context.labelLarge?.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                vertical: 20,
                horizontal: 18,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GenericSingleFilter<EnumReportsScreens>(
                    title: context.l10n.reportType,
                    items: EnumReportsScreens.values,
                    initialValue: selectedReportType,
                    onChanged: (value) =>
                        setState(() => selectedReportType = value),
                    emptyMessage: context.l10n.noItemsAvailable,
                    itemBuilder: (type) => FilterChooseModel(
                      label: type.title(context),
                      id: type.index,
                    ),
                  ),
                  const Divider(),
                  SizedBox(height: 20,),
                  DataSectionRow(
                    startDate: startDate,
                    endDate: endDate,
                    onDateChanged: ({DateTime? fromDate, DateTime? toDate}) {
                      setState(() {
                        startDate = fromDate;
                        endDate = toDate;
                      });
                    },
                    visible: false,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: PrimaryButton(
              onPressed: _createReport,
              text: context.l10n.createReport,
            ),
          )
        ],
      ),
    );
  }

  void _createReport() {
    if (selectedReportType == null) {
      context.errorToast(message: context.l10n.pleaseSelectReportType);
      return;
    }

    if (startDate == null || endDate == null) {
      context.errorToast(message: context.l10n.pleaseSelectDateRange);
      return;
    }

    final reportType = EnumReportsScreens.values[selectedReportType!.id!];

    widget.onCreate?.call(reportType, startDate!, endDate!);
    Navigator.of(context).pop();
  }
}
