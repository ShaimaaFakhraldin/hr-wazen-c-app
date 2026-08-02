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
import 'package:hr_wazen/shared/owner_chart/summary_card.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

@RoutePage()
class AnotherReportsScreen extends StatelessWidget {
  const AnotherReportsScreen({
    required this.title,
    required this.subTitle,
    required this.enumReportsScreens,
    this.initialFromDate,
    this.initialToDate,
    super.key,
  });

  final String title;
  final String subTitle;
  final EnumReportsScreens enumReportsScreens;
  final DateTime? initialFromDate;
  final DateTime? initialToDate;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OwnerReportsCubit>(),
      child: AnotherReportsScreenMain(
        title: title,
        subTitle: subTitle,
        enumReportsScreens: enumReportsScreens,
        initialFromDate: initialFromDate,
        initialToDate: initialToDate,
      ),
    );
  }
}

class AnotherReportsScreenMain extends StatefulWidget {
  const AnotherReportsScreenMain({
    required this.title,
    required this.subTitle,
    required this.enumReportsScreens,
    this.initialFromDate,
    this.initialToDate,
    super.key,
  });

  final String title;
  final String subTitle;
  final EnumReportsScreens enumReportsScreens;
  final DateTime? initialFromDate;
  final DateTime? initialToDate;

  @override
  State<AnotherReportsScreenMain> createState() =>
      _AnotherReportsScreenMainState();
}

class _AnotherReportsScreenMainState extends State<AnotherReportsScreenMain> {
  late final OwnerReportsCubit _cubit;
  static final _dateFormat = DateFormat('yyyy-MM-dd');

  @override
  void initState() {
    super.initState();
    _cubit = context.read<OwnerReportsCubit>();
    _seedFilterSelectionDates();
    _loadData();
    // _refreshData();
  }

  /// Seeds the filter sheet's remembered date range with the dates picked
  /// in the "Create Report" step, so opening the filter shows them instead
  /// of a blank range.
  void _seedFilterSelectionDates() {
    final fromDate = widget.initialFromDate;
    final toDate = widget.initialToDate;
    if (fromDate == null && toDate == null) return;

    switch (widget.enumReportsScreens) {
      case EnumReportsScreens.balances:
        _cubit.accountBalanceFilterSelection
          ..startDate = fromDate
          ..endDate = toDate;
      case EnumReportsScreens.statement:
        _cubit.accountStatementFilterSelection
          ..startDate = fromDate
          ..endDate = toDate;
      case EnumReportsScreens.sales:
        _cubit.salesFilterSelection
          ..startDate = fromDate
          ..endDate = toDate;
    }
  }

  void _loadData() {
    final fromDate = widget.initialFromDate != null
        ? _dateFormat.format(widget.initialFromDate!)
        : null;
    final toDate = widget.initialToDate != null
        ? _dateFormat.format(widget.initialToDate!)
        : null;

    switch (widget.enumReportsScreens) {
      case EnumReportsScreens.balances:
        _cubit.getAccountBalances(
          RequestAccountBalanceModel.createDefault(
            fromDate: fromDate,
            toDate: toDate,
          ),
        );
      case EnumReportsScreens.statement:
        _cubit.getAccountStatement(
          RequestAccountStatementModel.createDefault(
            fromDate: fromDate,
            toDate: toDate,
          ),
        );
      case EnumReportsScreens.sales:
        _cubit.getSales(
          RequestSalesModel.createDefault(fromDate: fromDate, toDate: toDate),
        );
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

  // ===================== Search =====================
  void _openSearchBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.85,
        child: _SearchSheet(
          enumReportsScreens: widget.enumReportsScreens,
          cubit: _cubit,
        ),
      ),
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
            if (widget.enumReportsScreens == EnumReportsScreens.sales)
              _buildSalesSummaryStats(),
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
                onTap: _openSearchBottomSheet,
                svgIconPath: Assets.svg.icSearchIcon.path,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Static totals row for the Sales report — cash vs credit sales.
  Widget _buildSalesSummaryStats() {
    final state = context.watch<OwnerReportsCubit>().state;
    String cashTotal = '0';
    String deferredTotal = '0';
    state.maybeWhen(
      salesLoaded: (_, summary) {
        cashTotal = summary?.cashTotal ?? '0';
        deferredTotal = summary?.deferredTotal ?? '0';
      },
      orElse: () {},
    );
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
      child: Row(
        children: [
          Expanded(
            child: buildSummaryCard(
              title: context.l10n.totalSalesCash,
              value: cashTotal,
              color: context.primary,
              context: context,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: buildSummaryCard(
              title: context.l10n.totalSalesCredit,
              value: deferredTotal,
              color: context.primary,
              context: context,
            ),
          ),
        ],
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
        salesLoaded: (_, __) => true,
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
          salesLoaded: (data, _) => _buildSalesList(data.data ?? []),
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
            noItemsFoundIndicatorBuilder: (_) => Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: 0,
                  child: AccountBalanceReportsItemWidget.loading(),
                ),
                Center(child: Text(context.l10n.noItemsFound)),
              ],
            ),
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

// ===================== Search bottom sheet =====================
class _SearchSheet extends StatefulWidget {
  const _SearchSheet({
    required this.enumReportsScreens,
    required this.cubit,
  });

  final EnumReportsScreens enumReportsScreens;
  final OwnerReportsCubit cubit;

  @override
  State<_SearchSheet> createState() => _SearchSheetState();
}

class _SearchSheetState extends State<_SearchSheet> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _matches(dynamic item, String query) {
    switch (widget.enumReportsScreens) {
      case EnumReportsScreens.balances:
        final model = item as AccountBalanceModel;
        return model.accName.toLowerCase().contains(query) ||
            model.accountNo.toString().contains(query);
      case EnumReportsScreens.statement:
        final model = item as AccountStatementModel;
        return model.accountName.toLowerCase().contains(query) ||
            model.accountNo.toString().contains(query);
      case EnumReportsScreens.sales:
        final model = item as SalesModel;
        return model.customerName.toLowerCase().contains(query) ||
            model.salesmanName.toLowerCase().contains(query) ||
            model.DocNo.toString().contains(query);
    }
  }

  List<dynamic> _loadedItems() {
    switch (widget.enumReportsScreens) {
      case EnumReportsScreens.balances:
        return widget.cubit.accountBalancesPagingController.items ?? [];
      case EnumReportsScreens.statement:
        return widget.cubit.accountStatementPagingController.items ?? [];
      case EnumReportsScreens.sales:
        return widget.cubit.salesPagingController.items ?? [];
    }
  }

  Widget _buildItem(dynamic item) {
    switch (widget.enumReportsScreens) {
      case EnumReportsScreens.balances:
        return AccountBalanceReportsItemWidget(
          model: item as AccountBalanceModel,
        );
      case EnumReportsScreens.statement:
        return AccountStatementReportsItemWidget(
          modelItem: item as AccountStatementModel,
        );
      case EnumReportsScreens.sales:
        return SalesReportsItemWidget(salesModelItem: item as SalesModel);
    }
  }

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = _query.trim().toLowerCase();
    final results = normalizedQuery.isEmpty
        ? _loadedItems()
        : _loadedItems()
            .where((item) => _matches(item, normalizedQuery))
            .toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Center(
            child: Text(
              context.l10n.search,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: context.l10n.searchNoOrLetter,
              prefixIcon: const Icon(Icons.search),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
          const Divider(),
          Expanded(
            child: results.isEmpty
                ? Center(child: Text(context.l10n.noItemsFound))
                : ListView.separated(
                    itemCount: results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 6),
                    itemBuilder: (_, index) => _buildItem(results[index]),
                  ),
          ),
        ],
      ),
    );
  }
}
