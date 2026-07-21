import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_credit_state.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/account_statement_reports_item_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/sales_reports_item_widget.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ReportsContentScreen extends StatefulWidget {
  const ReportsContentScreen({super.key});

  @override
  State<ReportsContentScreen> createState() => _ReportsContentScreenState();
}

class _ReportsContentScreenState extends State<ReportsContentScreen> {
  DateTime? _selectedDay;
  int selectedIndex = 0;
  bool loading = false;
  late final OwnerCreditCubit _cubit;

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
            child: BlocConsumer<OwnerCreditCubit, OwnerCreditState>(
              builder: (context, state) {
                final model = state.financialChartData?.data;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildFullWidthCalendar(context),
                    const SizedBox(height: 10),
                    BuildItemRow(
                      title: context.l10n.revenuesTitle,
                      value: '${model?.sales?.currentMonth ?? ''}',
                      percent: model?.sales?.differencePercent ?? 0,
                      color: Colors.green,
                      isIncrease: true,
                    ),
                    const SizedBox(height: 16),
                    BuildItemRow(
                      title: context.l10n.expensesTitle,
                      value: '${model?.purchases?.currentMonth ?? ''}',
                      percent: model?.purchases?.differencePercent ?? 0,
                      color: Colors.red,
                      isIncrease: false,
                    ),
                    const SizedBox(height: 16),
                    BuildItemRow(
                      title: context.l10n.netProfitTitle,
                      value: '${model?.profit?.currentMonth ?? ''}',
                      percent: model?.profit?.differencePercent ?? 0,
                      color: Colors.green,
                      isIncrease: true,
                    ),
                  ],
                );
              },
              listener: (BuildContext context, OwnerCreditState state) {},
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
          BlocBuilder<OwnerReportsCubit, OwnerReportsState>(
            buildWhen: (previous, current) => current.maybeWhen(
              savedReportFiltersLoaded: (_) => true,
              orElse: () => false,
            ),
            builder: (context, state) {
              final savedReports = state.maybeWhen(
                savedReportFiltersLoaded: (reports) => reports,
                orElse: () =>
                    context.read<OwnerReportsCubit>().savedReportFilters,
              );

              if (savedReports.isEmpty) {
                return Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(AppDimens.cXS),
                  decoration: ShapeDecoration(
                    color: context.cardColor,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x269B9B9B),
                        blurRadius: 5,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Text(
                    context.l10n.noFilteredReportsFound,
                    style: context.labelMedium?.copyWith(
                      fontSize: AppDimens.f2XL,
                      fontWeight: FontWeight.w600,
                      color: context.labelMedium?.color?.withValues(
                        alpha: 0.3,
                      ),
                      height: 1.4,
                    ),
                  ),
                );
              }

              final latest = savedReports.first;
              return ReportsItemWidget(
                title: latest.reportType.title(context),
                subtitle: '${latest.fromDate} - ${latest.toDate}',
                onTap: () {
                  context.router.push(
                    AnotherReportsRoute(
                      title: latest.reportType.title(context),
                      subTitle: context.l10n.reportsSubtitle,
                      enumReportsScreens: latest.reportType,
                      initialFromDate: DateTime.parse(latest.fromDate),
                      initialToDate: DateTime.parse(latest.toDate),
                    ),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 20),
          const ReportsSection(),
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
          context.read<OwnerCreditCubit>().getFinancialChart(
            false,
            datetime: _selectedDay,
          );
        });
      },
    );
  }
}

class ReportsSection extends StatelessWidget {
  const ReportsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OwnerCreditCubit, OwnerCreditState>(
      builder: (context, state) {
        final recordModelData = state.firstRecordData?.data;
        return Skeletonizer(
          enabled: state.isFirstRecordLoading,
          child: Column(
            children: [
              /// sales row
              _salesRow(context, recordModelData?.firstSale),
              const SizedBox(height: 20),

              /// account statement row
              _accountStatementRow(
                context,
                recordModelData?.firstAccountStatement,
              ),

              const SizedBox(height: 20),

              /// account balances row
              _accountBalancesRow(
                context,
                recordModelData?.firstAccountBalance,
              ),

              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _salesRow(BuildContext context, SalesModel? salesModelItem) {
    return Column(
      children: [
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
        SalesReportsItemWidget(
          salesModelItem: salesModelItem ?? const SalesModel(),
        ),
      ],
    );
  }

  Widget _accountStatementRow(
    BuildContext context,
    AccountStatementModel? modelItem,
  ) {
    return Column(
      children: [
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
        AccountStatementReportsItemWidget(
          modelItem: modelItem ?? const AccountStatementModel(),
        ),
      ],
    );
  }

  Widget _accountBalancesRow(BuildContext context, AccountBalanceModel? model) {
    return Column(
      children: [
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
        AccountBalanceReportsItemWidget(
          model: model ?? const AccountBalanceModel(),
        ),
      ],
    );
  }
}
