import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/anther_reports_item_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/account_balance_report_filter.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/account_statement_report_filter.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/report_filter_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/icon_custom_button.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';

@RoutePage()
class AnotherReportsScreen extends StatelessWidget {
  const AnotherReportsScreen({
    required this.title,
    required this.subTitle,
    super.key,
  });

  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.primary,
      body: MainScrollBody(
        header: SecondaryAppbar(
          title: title,
          withMore: true,
          moreWidget: InkWell(
            onTap: () {
              Widget? bottomSheetContent;
            switch (title) {
              case final t when t == context.l10n.salesReportsTitle:
                  bottomSheetContent = const ReportFilterWidget();
                  break;

              case final t when t == context.l10n.accountStatementReportsTitle:
                  bottomSheetContent = const AccountStatementReportFilter();
                  break;

              case final t when t == context.l10n.accountBalancesTitle:
                  bottomSheetContent = const AccountBalanceReportFilter();
                  break;

                default:
                  return;
              }

              _openCleanBottomSheet(context, bottomSheetContent);
            },
            child: Container(
              margin: const EdgeInsetsDirectional.only(end: 20),
              child: Assets.svg.icFilter.svg(),
            ),
          ),
        ),
        mainView: Column(
          children: [
            InkWell(
              onTap: () {},
              child: Container(
                margin: const EdgeInsets.only(
                  right: 20,
                  left: 20,
                  top: 20,
                ),
                child: SectionTitleContainerHeader(
                  title: title,
                  subtitle: subTitle,
                  widget: Row(
                    children: [
                      IconCustomButton(
                        onTap: () { context.openBottomSheet(

                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(AppDimens.sm),
                              topRight: Radius.circular(AppDimens.sm),
                            ),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: const ReportFilterWidget(),
                        );},
                        svgIconPath: Assets.svg.icPrintDuotone.path,
                      ),
                      const SizedBox(width: 5),
                      IconCustomButton(
                        onTap: () {},
                        svgIconPath: Assets.svg.icSearchIcon.path,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: 10,
                shrinkWrap: true,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return const AntherReportsItemWidget();
                },
              ),
            ),
          ],
        ),
        onRefresh: () async {},
      ),
    );
  }

  void _showDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          key: UniqueKey(),
          backgroundColor: context.surface,
          title: Text(
            context.l10n.selectDateTitle,
            style: const TextStyle(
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
              child: Text(context.l10n.cancelButton),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(context.l10n.okButton),
            ),
          ],
        );
      },
    );
  }
  void _openCleanBottomSheet(BuildContext context, Widget child) {
    context.openBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      backgroundColor: Colors.white,
      child: child,
    );
  }
}
