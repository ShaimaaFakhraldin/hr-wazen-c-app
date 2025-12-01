import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/enum/enum_reports_screens.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/anther_reports_item_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/build_item_row.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/reports_item_widget.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';

class ReportsContentScreen extends StatefulWidget {
  const ReportsContentScreen({super.key});

  @override
  State<ReportsContentScreen> createState() => _ReportsContentScreenState();
}

class _ReportsContentScreenState extends State<ReportsContentScreen> {
  DateTime? _selectedDay;
  int selectedIndex = 0;
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return body(context);
  }

  Widget body(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          MainCardWidget(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildFullWidthCalendar(context),
                const SizedBox(height: 10),
                BuildItemRow(
                  title: context.l10n.revenuesTitle,
                  value: '1.2M',
                  percent: 65,
                  color: Colors.green,
                  isIncrease: true,
                ),
                const SizedBox(height: 16),
                BuildItemRow(
                  title: context.l10n.expensesTitle,
                  value: '0.8M',
                  percent: 12,
                  color: Colors.red,
                  isIncrease: false,
                ),
                const SizedBox(height: 16),
                BuildItemRow(
                  title: context.l10n.netProfitTitle,
                  value: '1.2M',
                  percent: 65,
                  color: Colors.green,
                  isIncrease: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: () {
              context.router.pushPath(RoutePaths.generalReportsRoute);
            },
            child: SectionTitleContainerHeader(
              title: context.l10n.generalReportsTitle,
              subtitle: context.l10n.reportsSubtitle,
              widget: Text(
                context.l10n.viewAll,
                style: context.titleSmall?.copyWith(
                  color: context.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const ReportsItemWidget(),
          const SizedBox(height: 20),
          InkWell(
            onTap: () {
              context.router.push(
                AnotherReportsRoute(
                  title: context.l10n.salesReportsTitle,
                  subTitle: context.l10n.reportsSubtitle,
                  enumReportsScreens: EnumReportsScreens.sales,
                ),
              );
            },
            child: SectionTitleContainerHeader(
              title: context.l10n.salesReportsTitle,
              subtitle: context.l10n.reportsSubtitle,
              widget: Text(
                context.l10n.viewAll,
                style: context.titleSmall?.copyWith(
                  color: context.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const AntherReportsItemWidget(),
          const SizedBox(height: 20),
          InkWell(
            onTap: () {
              context.router.push(
                AnotherReportsRoute(
                  title: context.l10n.accountStatementReportsTitle,
                  subTitle: context.l10n.reportsSubtitle,
                  enumReportsScreens: EnumReportsScreens.statement,
                ),
              );
            },
            child: SectionTitleContainerHeader(
              title: context.l10n.accountStatementReportsTitle,
              subtitle: context.l10n.reportsSubtitle,
              widget: Text(
                context.l10n.viewAll,
                style: context.titleSmall?.copyWith(
                  color: context.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const AntherReportsItemWidget(),
          const SizedBox(height: 20),
          InkWell(
            onTap: () {
              context.router.push(
                AnotherReportsRoute(
                  enumReportsScreens: EnumReportsScreens.balances,

                  title: context.l10n.accountBalancesTitle,
                  subTitle: context.l10n.reportsSubtitle,
                ),
              );
            },
            child: SectionTitleContainerHeader(
              title: context.l10n.accountBalancesTitle,
              subtitle: context.l10n.reportsSubtitle,
              widget: Text(
                context.l10n.viewAll,
                style: context.titleSmall?.copyWith(
                  color: context.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const AntherReportsItemWidget(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildFullWidthCalendar(BuildContext context) {
    return DateSelectorWidget(
      showHeaderOnly: true,
      lange: context.l10n.localeName,
      textColor: context.adaptiveText,
      events: const [],
      eventDateKey: '',
      statusColors: const {},
      statusModelKey: 'status',
      selectedDate: _selectedDay ?? DateTime.now(),
      onDateSelected: (date, focusedDay) {
        setState(() {
          _selectedDay = date;
        });
      },
    );
  }
}
