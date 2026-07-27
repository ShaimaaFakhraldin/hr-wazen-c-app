import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/presentation/widgets/custom_check_button.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/filtter_dropdown/generic_multi_filter.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/filtter_dropdown/generic_single_filter.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/buttons/primary_outlined_button.dart';
import 'package:intl/intl.dart';

class AccountStatementReportFilter extends StatefulWidget {
  const AccountStatementReportFilter({super.key, this.onApply});

  final void Function(RequestAccountStatementModel)? onApply;

  @override
  State<AccountStatementReportFilter> createState() =>
      _AccountStatementReportFilterState();
}

class _AccountStatementReportFilterState
    extends State<AccountStatementReportFilter> {
  DateTime? startDate;
  DateTime? endDate;
  bool hideBeginningBalance = false;

  FilterChooseModel? costCenter;
  FilterChooseModel? account;
  List<FilterChooseModel> analyticAccounts = [];
  List<FilterChooseModel> selectedBranches = [];

  @override
  void initState() {
    super.initState();

    final cubit = context.read<OwnerReportsCubit>();
    final selection = cubit.accountStatementFilterSelection;
    startDate = selection.startDate;
    endDate = selection.endDate;
    hideBeginningBalance = selection.hideBeginningBalance;
    costCenter = selection.costCenter;
    account = selection.account;
    analyticAccounts = List.of(selection.analyticAccounts);
    selectedBranches = List.of(selection.branches);

    cubit.loadAccountStatementFilter();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OwnerReportsCubit, OwnerReportsState>(
      listener: (context, state) {
        state.maybeWhen(
          salesFilterError: (error) {
            context.errorToast(
              message: error.message ?? context.l10n.errorLoadingFilters1,
            );
          },
          orElse: () {},
        );
      },
      buildWhen: (previous, current) => current.maybeWhen(
        accountStatementFilterEmpty: () => true,
        accountStatementFilterError: (_) => true,
        accountStatementFilterLoading: () => true,
        accountStatementFilterLoaded: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return Container(
          width: context.screenWidth,
          height: context.screenHeight * 0.84,
          decoration: BoxDecoration(
            color: context.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(12),
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: state.maybeWhen(
                  accountStatementFilterLoading: () =>
                      const Center(child: CircularProgressIndicator()),
                  accountStatementFilterLoaded: _filtersLoaded,
                  orElse: () => const SizedBox.shrink(),
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: PrimaryOutlinedButton(
                          onPressed: _resetFilter,
                          text: context.l10n.reset,
                          borderRadius: AppDimens.fL,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: PrimaryButton(
                          onPressed: _applyFilter,
                          text: context.l10n.doneButton,
                          borderRadius: AppDimens.fL,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ===========================================================================
  // FILTER UI
  // ===========================================================================
  Widget _filtersLoaded(FilterAccountStatementModel filterData) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ALLOW ANALYTIC ACCOUNTS
          Row(
            children: [
              CustomCheckButton(
                size: 18,
                isChecked: filterData.allowAnalyticAccounts,
                checkedColor: Theme.of(context).colorScheme.primary,
                onTap: () {},
              ),
              const SizedBox(width: 10),
              Text(context.l10n.allowAnalyticAccounts),
            ],
          ),
          const Divider(),

          // HIDE BEGINNING BALANCE
          Row(
            children: [
              CustomCheckButton(
                size: 18,
                isChecked: hideBeginningBalance,
                onTap: () {
                  setState(() => hideBeginningBalance = !hideBeginningBalance);
                },
                checkedColor: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 10),
              Text(context.l10n.hideBeginningBalance),
            ],
          ),
          const Divider(),

          // BRANCHES
          GenericMultiFilter<BranchesModel?>(
            title: context.l10n.branches,
            items: filterData.branches,
            initialValues: selectedBranches,
            onChanged: (value) => setState(() => selectedBranches = value),
            emptyMessage: context.l10n.noBranchesAvailable,
            itemBuilder: (branch) => FilterChooseModel(
              label: branch?.name ?? context.l10n.noLabel,
              id: branch?.accountNo,
            ),
          ),
          const Divider(),

          // ACCOUNTS
          GenericSingleFilter<AccountsModel?>(
            title: context.l10n.accounts,
            items: filterData.accounts ?? [],
            initialValue: account,
            emptyMessage: context.l10n.noAccountsAvailable,
            onChanged: (value) => setState(() => account = value),
            itemBuilder: (item) => FilterChooseModel(
              label: item!.name,
              id: item.accountNo,
            ),
          ),
          const Divider(),

          // COST CENTERS
          GenericSingleFilter<FilterAccountStatementDataCostCentersModel?>(
            title: context.l10n.costCenters,
            items: filterData.costCenters,
            initialValue: costCenter,
            emptyMessage: context.l10n.noCostCentersAvailable,
            onChanged: (value) => setState(() => costCenter = value),
            itemBuilder: (item) => FilterChooseModel(
              label: item?.name ?? context.l10n.noLabel,
              id: item?.CostcntrNo,
            ),
          ),
          const Divider(),

          // ANALYTIC ACCOUNTS
          GenericMultiFilter<FilterAccountStatementDataAnalyticAccountsModel?>(
            title: context.l10n.analyticAccounts,
            items: filterData.analyticAccounts,
            initialValues: analyticAccounts,
            onChanged: (value) => setState(() => analyticAccounts = value),
            emptyMessage: context.l10n.noBranchesAvailable,
            itemBuilder: (item) => FilterChooseModel(
              label: item!.name ?? context.l10n.noLabel,
              id: item.AccAnalyticNo != null
                  ? int.parse(item.AccAnalyticNo!)
                  : null,
            ),
          ),
          const Divider(),

          // DATE RANGE
          DataSectionRow(
            startDate: startDate,
            endDate: endDate,
            onDateChanged: ({DateTime? fromDate, DateTime? toDate}) {
              setState(() {
                startDate = fromDate;
                endDate = toDate;
              });
            },
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // APPLY FILTER
  // ===========================================================================
  void _resetFilter() {
    setState(() {
      startDate = null;
      endDate = null;
      hideBeginningBalance = false;
      costCenter = null;
      account = null;
      analyticAccounts = [];
      selectedBranches = [];
    });
  }

  void _applyFilter() {
    if (account == null || account!.id == null) {
      context.errorToast(
        message: context.l10n.pleaseSelectAccount,
      );
      return;
    }

    if (startDate == null || endDate == null) {
      context.errorToast(
        message: context.l10n.pleaseSelectDateRange,
      );
      return;
    }

    final cubit = context.read<OwnerReportsCubit>();

    cubit.accountStatementFilterSelection
      ..startDate = startDate
      ..endDate = endDate
      ..hideBeginningBalance = hideBeginningBalance
      ..costCenter = costCenter
      ..account = account
      ..analyticAccounts = List.of(analyticAccounts)
      ..branches = List.of(selectedBranches);

    final request = cubit.requestAccountStatementModel.copyWith(
      page: 1,
      perPage: 15,
      accountNo: account!.id!,
      fromDate: DateFormat('yyyy-MM-dd').format(startDate!),
      toDate: DateFormat('yyyy-MM-dd').format(endDate!),
      branchNos: selectedBranches.map((e) => e.id!).toList(),
      analyticNos: analyticAccounts.map((e) => e.id!).toList(),
      costCenterNo: costCenter?.id,
      hideBeginningBalance: hideBeginningBalance,
    );

    cubit.requestAccountStatementModel = request;
    widget.onApply?.call(request);
    Navigator.of(context).pop();
  }
}
