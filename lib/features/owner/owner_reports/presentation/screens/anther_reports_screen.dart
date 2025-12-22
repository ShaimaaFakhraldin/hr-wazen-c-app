import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/icon_custom_button.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';

@RoutePage()
class AnotherReportsScreen extends StatelessWidget {
  const AnotherReportsScreen({
    required this.title,
    required this.subTitle,
    required this.enumReportsScreens,
    super.key,
  });

  final String title;
  final String subTitle;
  final EnumReportsScreens enumReportsScreens;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OwnerReportsCubit>(
      create: (_) => getIt<OwnerReportsCubit>(),
      child: AnotherReportsScreenMain(
        title: title,
        subTitle: subTitle,
        enumReportsScreens: enumReportsScreens,
      ),
    );
  }
}

class AnotherReportsScreenMain extends StatefulWidget {
  const AnotherReportsScreenMain({
    required this.title,
    required this.subTitle,
    required this.enumReportsScreens,
    super.key,
  });

  final String title;
  final String subTitle;
  final EnumReportsScreens enumReportsScreens;

  @override
  State<AnotherReportsScreenMain> createState() =>
      _AnotherReportsScreenMainState();
}

class _AnotherReportsScreenMainState extends State<AnotherReportsScreenMain> {
  DateTime? fromDate;
  DateTime? toDate;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<OwnerReportsCubit>();
    fromDate = DateTime(2025, 1, 1);
    toDate = DateTime(2025, 12, 17);

    _loadData(cubit);
  }

  void _loadData(OwnerReportsCubit cubit) {
    switch (widget.enumReportsScreens) {
      case EnumReportsScreens.balances:
        cubit.loadAccountBalances(
          RequestAccountBalanceModel(
            page: 1,
            perPage: 15,
            accNature: [2],
            generalLedger: true,
            branchNos: [],
            fromDate: fromDate!
                .toIso8601String()
                .split('T')
                .first,
            toDate: toDate!
                .toIso8601String()
                .split('T')
                .first,
          ),
        );
      case EnumReportsScreens.statement:
        cubit.loadAccountStatement(
          RequestAccountStatementModel(
            page: 1,
            perPage: 15,
            fromDate: fromDate!
                .toIso8601String()
                .split('T')
                .first,
            toDate: toDate!
                .toIso8601String()
                .split('T')
                .first,
            costCenterNo: null,
            accountNo: 303
          ),
        );
      case EnumReportsScreens.sales:
        cubit.loadSales(
            RequestSalesModel.fromJson({
              "page": 1,
              "per_page": 5,
              "accountNo": 303, // رقم الحساب // required  هنختاره من get accounts
              "fromDate": "2025-01-01", // required
              "toDate": "2025-12-17", // required
              "branchNos": [ // الفروع
                // 554601
              ],
              "analyticNos": [ // الحساب التحليلى
              ],
              "costCenterNo": null, // مركز التكلفة
              "hideBeginningBalance": false //  بدون رصيد أول المدة
            })
          // RequestSalesModel(
          //   page: 1,
          //   perPage: 15,
          //   fromDate:  "2025-01-01",
          //   toDate: "2025-11-19",
          //   branchNos: [],
          // ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OwnerReportsCubit>();

    return Scaffold(
      backgroundColor: context.primary,
      body: MainScrollBody(
        header: SecondaryAppbar(
          title: widget.title,
          withMore: true,
          moreWidget: InkWell(
            onTap: () {
              Widget? bottomSheetContent;
              switch (widget.enumReportsScreens) {
                case EnumReportsScreens.balances:
                  bottomSheetContent = AccountBalanceReportFilter(
                    onApply: cubit.loadAccountBalances,
                  );
                case EnumReportsScreens.statement:
                  bottomSheetContent = AccountStatementReportFilter(
                    onApply: cubit.loadAccountStatement,
                  );
                case EnumReportsScreens.sales:
                  bottomSheetContent = ReportFilterWidget(
                    onApply: cubit.loadSales,
                  );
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
                margin: const EdgeInsets.only(right: 20, left: 20, top: 20),
                child: SectionTitleContainerHeader(
                  title: widget.title,
                  subtitle: widget.subTitle,
                  widget: Row(
                    children: [
                      IconCustomButton(
                        onTap: () {},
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
              child: BlocConsumer<OwnerReportsCubit, OwnerReportsState>(
                listener: (previous, current) {
                  current.maybeWhen(
                    accountBalancesError: (error) =>
                        context.errorToast(message: error.message ?? ''),
                    accountStatementError: (error) =>
                        context.errorToast(message: error.message ?? ''),
                    salesError: (error) =>
                        context.errorToast(message: error.message ?? ''),
                    orElse: () {},
                  );
                },
                builder: (context, state) {
                  return state.maybeWhen(
                    accountBalancesLoading: () =>
                    const Center(child: CircularProgressIndicator()),
                    accountBalancesEmpty: () =>
                    const Center(child: Text('No Account Balances found')),
                    accountBalancesLoaded: (data) => _buildList(data.data),
                    accountStatementLoading: () =>
                    const Center(child: CircularProgressIndicator()),
                    accountStatementEmpty: () =>
                    const Center(child: Text('No Account Statement found')),
                    accountStatementLoaded: (data) =>
                        _buildaccountStatementList(data.data!),
                    salesLoading: () =>
                    const Center(child: CircularProgressIndicator()),
                    salesEmpty: () =>
                    const Center(child: Text('No Sales found')),
                    salesLoaded: (data) => _buildSalesList(data.data!),
                    orElse: () => const SizedBox.shrink(),
                  );
                },
              ),
            ),
          ],
        ),
        onRefresh: () async => _loadData(cubit),
      ),
    );
  }

  Widget _buildList(List<AccountBalanceModel>? data) {
    if (data == null || data.isEmpty) {
      return const Center(child: Text('No Data'));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: data.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, index) => AccountBalanceReportsItemWidget(model:data[index]),
    );
  }
  Widget _buildSalesList( List<SalesModel> dataSales) {
    if (dataSales.isEmpty) {
      return const Center(child: Text('No Data'));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: dataSales.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, index) => SalesReportsItemWidget(
          salesModelItem:dataSales[index]),
    );
  }
  Widget _buildaccountStatementList( List<AccountStatementModel> dataSales) {
    if (dataSales.isEmpty) {
      return const Center(child: Text('No Data'));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: dataSales.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, index) => AccountStatementReportsItemWidget(
          modelItem:dataSales[index]),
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
