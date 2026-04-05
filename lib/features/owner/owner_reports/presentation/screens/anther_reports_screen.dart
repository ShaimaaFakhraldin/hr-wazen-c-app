// ignore_for_file: use_build_context_synchronously
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/account_statement_reports_item_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/sales_reports_item_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/icon_custom_button.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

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
    return BlocProvider(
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
  late final OwnerReportsCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<OwnerReportsCubit>();
    _loadData();
    // _refreshData();
  }

  void _loadData() {
    switch (widget.enumReportsScreens) {
      case EnumReportsScreens.balances:
        _cubit.getAccountBalances(RequestAccountBalanceModel.createDefault());
      case EnumReportsScreens.statement:
        _cubit.getAccountStatement(
          RequestAccountStatementModel.createDefault(),
        );
      case EnumReportsScreens.sales:
        _cubit.getSales(RequestSalesModel.createDefault());
    }
  }

  void _refreshData() {
    switch (widget.enumReportsScreens) {
      case EnumReportsScreens.balances:
        _cubit.accountBalancesPagingController.addListener(() {
          _cubit.getAccountBalances(RequestAccountBalanceModel.createDefault());
        });
      case EnumReportsScreens.statement:
        _cubit.accountStatementPagingController.addListener(() {
          _cubit.getAccountStatement(
            RequestAccountStatementModel.createDefault(),
          );
        });

      case EnumReportsScreens.sales:
        _cubit.salesPagingController.addListener(() {
          _cubit.getSales(RequestSalesModel.createDefault());
        });
    }
  }

  void _openFilterBottomSheet(Widget child) {
    context.openBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      backgroundColor: Colors.white,
      child: BlocProvider.value(value: _cubit, child: child),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: context.primary,
      body: MainScrollBody(
        header: _buildHeader(context),
        mainView: Column(
          children: [
            _buildHeaderSection(),
            Expanded(child: _buildReportContent()),
          ],
        ),
        onRefresh: () async => _loadData(),
      ),
    );
  }

  /// Header with filter icon
  Widget _buildHeader(BuildContext context) {
    return SecondaryAppbar(
      title: widget.title,
      withMore: true,
      moreWidget: InkWell(
        onTap: () {
          Widget bottomSheetContent;
          switch (widget.enumReportsScreens) {
            case EnumReportsScreens.balances:
              bottomSheetContent = AccountBalanceReportFilterPage(
                onApply: _cubit.getAccountBalances,
              );
            case EnumReportsScreens.statement:
              bottomSheetContent = AccountStatementReportFilter(
                onApply: _cubit.getAccountStatement,
              );
            case EnumReportsScreens.sales:
              bottomSheetContent = SalesFilterPage(onApply: _cubit.getSales);
          }
          _openFilterBottomSheet(bottomSheetContent);
        },
        child: Container(
          margin: const EdgeInsetsDirectional.only(end: 20),
          child: Assets.svg.icFilter.svg(),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return InkWell(
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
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
    );
  }

  /// Report content based on enum type
  Widget _buildReportContent() {
    switch (widget.enumReportsScreens) {
      case EnumReportsScreens.balances:
        return _buildBalancesBloc();
      case EnumReportsScreens.statement:
        return _buildStatementBloc();
      case EnumReportsScreens.sales:
        return _buildSalesBloc();
    }
  }

  // ===================== BlocConsumers using maybeWhen =====================
  Widget _buildBalancesBloc() {
    return BlocConsumer<OwnerReportsCubit, OwnerReportsState>(
      buildWhen: (_, curr) {
        return curr.maybeWhen(
          accountBalancesLoading: () => true,
          accountBalancesEmpty: () => true,
          accountBalancesError: (_) => true,
          accountBalancesLoaded: (_) => true,
          orElse: () => false,
        );
      },
      listenWhen: (_, curr) {
        return curr.maybeWhen(
          accountBalancesLoading: () => true,
          accountBalancesEmpty: () => true,
          accountBalancesError: (_) => true,
          accountBalancesLoaded: (_) => true,
          orElse: () => false,
        );
      },
      listener: (_, state) {
        state.maybeWhen(
          accountBalancesError: (error) =>
              context.errorToast(message: error.message ?? ''),
          orElse: () {},
        );
      },
      builder: (_, state) {
        return state.maybeWhen(
          accountBalancesLoading: () => LoadingListView.column(
            child: AccountBalanceReportsItemWidget.loading(),
          ),
          accountBalancesEmpty: () =>
              EmptyView(emptyMessage: context.l10n.noAccountBalancesFound),
          accountBalancesError: (error) => EmptyView(
            emptyMessage: error.message ?? context.l10n.someErrorOccurred,
          ),
          accountBalancesLoaded: (data) => _buildAccountBalanceList(data.data),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildStatementBloc() {
    return BlocConsumer<OwnerReportsCubit, OwnerReportsState>(
      buildWhen: (_, curr) => curr.maybeWhen(
        accountStatementLoading: () => true,
        accountStatementEmpty: () => true,
        accountStatementError: (_) => true,
        accountStatementLoaded: (_) => true,
        orElse: () => false,
      ),
      listenWhen: (_, curr) => curr.maybeWhen(
        accountStatementError: (_) => true,
        orElse: () => false,
      ),
      listener: (_, state) {
        state.maybeWhen(
          accountStatementError: (error) =>
              context.errorToast(message: error.message ?? ''),
          orElse: () {},
        );
      },
      builder: (_, state) {
        return state.maybeWhen(
          accountStatementLoading: () => LoadingListView.column(
            child: AccountStatementReportsItemWidget.loading(),
          ),
          accountStatementEmpty: () => EmptyView(
            emptyMessage: context.l10n.noAccountStatementFound,
          ),
          accountStatementError: (error) => EmptyView(
            emptyMessage: error.message ?? context.l10n.someErrorOccurred,
          ),
          accountStatementLoaded: (data) =>
              _buildAccountStatementList(data.data ?? []),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildSalesBloc() {
    return BlocConsumer<OwnerReportsCubit, OwnerReportsState>(
      buildWhen: (_, curr) => curr.maybeWhen(
        salesLoading: () => true,
        salesEmpty: () => true,
        salesError: (_) => true,
        salesLoaded: (_) => true,
        orElse: () => false,
      ),
      listenWhen: (_, curr) => curr.maybeWhen(
        salesError: (_) => true,
        orElse: () => false,
      ),
      listener: (_, state) {
        state.maybeWhen(
          salesError: (error) =>
              context.errorToast(message: error.message ?? ''),
          orElse: () {},
        );
      },
      builder: (_, state) {
        return state.maybeWhen(
          salesLoading: () =>
              LoadingListView.column(child: SalesReportsItemWidget.loading()),
          salesError: (error) => EmptyView(
            emptyMessage: error.message ?? context.l10n.someErrorOccurred,
          ),
          salesEmpty: () => EmptyView(emptyMessage: context.l10n.noSalesFound),
          salesLoaded: (data) => _buildSalesList(data.data ?? []),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  // ===================== Lists per report type =====================
  Widget _buildAccountBalanceList(List<AccountBalanceModel>? data) {
    if (data == null || data.isEmpty) {
      return Center(child: Text(context.l10n.noData));
    }
    return RefreshIndicator.adaptive(
      onRefresh: () async => _cubit.accountBalancesPagingController.refresh(),
      child: ListenableBuilder(
        listenable: _cubit.accountBalancesPagingController,
        builder: (context, _) => PagedListView<int, AccountBalanceModel>(
          padding: const EdgeInsets.all(16),
          state: _cubit.accountBalancesPagingController.value,
          fetchNextPage: _cubit.accountBalancesPagingController.fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<AccountBalanceModel>(
            firstPageProgressIndicatorBuilder: (_) =>
                AccountBalanceReportsItemWidget.loading(),
            noItemsFoundIndicatorBuilder: (_) =>
                Center(child: Text(context.l10n.noItemsFound)),
            itemBuilder: (_, item, __) =>
                AccountBalanceReportsItemWidget(model: item),
          ),
        ),
      ),
    );
  }

  Widget _buildAccountStatementList(List<AccountStatementModel> data) {
    if (data.isEmpty) return Center(child: Text(context.l10n.noData));
    return RefreshIndicator.adaptive(
      onRefresh: () async => _cubit.accountStatementPagingController.refresh(),
      child: ListenableBuilder(
        listenable: _cubit.accountStatementPagingController,
        builder: (context, _) =>
            PagedListView<int, AccountStatementModel>(
          padding: const EdgeInsets.all(16),
          state: _cubit.accountStatementPagingController.value,
          fetchNextPage:
              _cubit.accountStatementPagingController.fetchNextPage,
          builderDelegate:
              PagedChildBuilderDelegate<AccountStatementModel>(
            firstPageProgressIndicatorBuilder: (_) =>
                AccountStatementReportsItemWidget.loading(),
            noItemsFoundIndicatorBuilder: (_) =>
                Center(child: Text(context.l10n.noItemsFound)),
            itemBuilder: (_, item, __) =>
                AccountStatementReportsItemWidget(modelItem: item),
          ),
        ),
      ),
    );
  }

  Widget _buildSalesList(List<SalesModel> data) {
    if (data.isEmpty) return Center(child: Text(context.l10n.noData));
    return RefreshIndicator.adaptive(
      onRefresh: () async => _cubit.salesPagingController.refresh(),
      child: ListenableBuilder(
        listenable: _cubit.salesPagingController,
        builder: (context, _) => PagedListView<int, SalesModel>(
          padding: const EdgeInsets.all(16),
          state: _cubit.salesPagingController.value,
          fetchNextPage: _cubit.salesPagingController.fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<SalesModel>(
            firstPageProgressIndicatorBuilder: (_) =>
                SalesReportsItemWidget.loading(),
            noItemsFoundIndicatorBuilder: (_) =>
                Center(child: Text(context.l10n.noItemsFound)),
            itemBuilder: (_, item, __) =>
                SalesReportsItemWidget(salesModelItem: item),
          ),
        ),
      ),
    );
  }
}
