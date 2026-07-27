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

class AccountBalanceReportFilterPage extends StatefulWidget {
  const AccountBalanceReportFilterPage({super.key, this.onApply});

  final void Function(RequestAccountBalanceModel)? onApply;

  @override
  State<AccountBalanceReportFilterPage> createState() =>
      _AccountBalanceReportFilterPageState();
}

class _AccountBalanceReportFilterPageState
    extends State<AccountBalanceReportFilterPage> {
  DateTime? startDate;
  DateTime? endDate;
  bool generalLedger = true;

  FilterChooseModel? level;
  FilterChooseModel? account;
  FilterChooseModel? fromAccount;
  FilterChooseModel? toAccount;
  FilterChooseModel? accountType;
  List<FilterChooseModel> accNatureOption = [];
  List<FilterChooseModel> selectedBranches = [];

  @override
  void initState() {
    super.initState();

    final cubit = context.read<OwnerReportsCubit>();
    final selection = cubit.accountBalanceFilterSelection;
    startDate = selection.startDate;
    endDate = selection.endDate;
    generalLedger = selection.generalLedger;
    level = selection.level;
    account = selection.account;
    fromAccount = selection.fromAccount;
    toAccount = selection.toAccount;
    accountType = selection.accountType;
    accNatureOption = List.of(selection.accNature);
    selectedBranches = List.of(selection.branches);

    cubit.loadAccountBalancesFilter('${level?.id ?? 1}');
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OwnerReportsCubit, OwnerReportsState>(
      listener: (context, state) {
        state.maybeWhen(
          accountBalancesFilterError: (error) {
            context.errorToast(
              message: error.message ?? context.l10n.errorLoadingFilters1,
            );
          },
          orElse: () {},
        );
      },
      buildWhen: (previous, current) {
        return current.maybeWhen(
          accountBalancesFilterLoading: () => true,
          accountBalancesFilterLoaded: (_) => true,
          orElse: () => false,
        );
      },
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
                  accountBalancesFilterLoading: () =>
                      const Center(child: CircularProgressIndicator()),
                  accountBalancesFilterLoaded: _filtersLoaded,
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
  Widget _filtersLoaded(FilterAccountBalanceModel filterData) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomCheckButton(
                size: 18,
                isChecked: generalLedger,
                onTap: () {
                  setState(() => generalLedger = !generalLedger);
                  _resetDependentFilters();
                },
                checkedColor: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 10),
              Text(context.l10n.generalLedger),
            ],
          ),
          const Divider(),

          // LEVELS
          GenericSingleFilter<FilterAccountBalanceLevelsModel?>(
            title: context.l10n.levels,
            items: filterData.levels,
            initialValue: level,
            onChanged: (value) {
              _resetDependentFilters();
              context.read<OwnerReportsCubit>().loadAccountBalancesFilter(
                '${value?.id}',
              );
              setState(() => level = value);
            },
            itemBuilder: (item) => FilterChooseModel(
              label: item?.label?.toString() ?? context.l10n.noLabel,
              id: item?.value,
            ),
          ),
          const Divider(),

          if (!generalLedger) ...[
            const SizedBox(height: 10),

            GenericSingleFilter<AccountsModel?>(
              title: context.l10n.fromAccount,
              items: filterData.accounts ?? [],
              initialValue: fromAccount,
              emptyMessage: context.l10n.noAccountsAvailable,
              onChanged: (value) => setState(() => fromAccount = value),
              itemBuilder: (item) => FilterChooseModel(
                label: item!.name,
                id: item.accountNo,
              ),
            ),

            GenericSingleFilter<AccountsModel?>(
              title: context.l10n.toAccount,
              items: filterData.accounts ?? [],
              initialValue: toAccount,
              emptyMessage: context.l10n.noAccountsAvailable,
              onChanged: (value) => setState(() => toAccount = value),
              itemBuilder: (item) => FilterChooseModel(
                label: item!.name,
                id: item.accountNo,
              ),
            ),
            const Divider(),
          ],

          // BRANCHES
          GenericMultiFilter<BranchesModel>(
            title: context.l10n.branches,
            items: filterData.branches,
            initialValues: selectedBranches,
            onChanged: (value) => setState(() => selectedBranches = value),
            emptyMessage: context.l10n.noBranchesAvailable,
            itemBuilder: (branch) => FilterChooseModel(
              label: branch.name,
              id: branch.accountNo,
            ),
          ),
          const Divider(),

          // ACCOUNT TYPES
          GenericSingleFilter<AccountTypes?>(
            title: context.l10n.accountTypes,
            items: filterData.accountTypes,
            initialValue: accountType,
            emptyMessage: context.l10n.noAccountTypesAvailable,
            onChanged: (value) => setState(() => accountType = value),
            itemBuilder: (item) => FilterChooseModel(
              label: item!.name,
              id: item.type,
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

          // ACCOUNT NATURE
          GenericMultiFilter<FilterAccountBalanceAccNatureOptionsModel?>(
            title: context.l10n.accountNature,
            items: filterData.accNatureOptions,
            initialValues: accNatureOption,
            onChanged: (value) => setState(() => accNatureOption = value),
            emptyMessage: context.l10n.noItemsAvailable,
            itemBuilder: (item) => FilterChooseModel(
              label: item!.label ?? context.l10n.noLabel,
              id: item.value,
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
  // RESET LOGIC
  // ===========================================================================
  void _resetDependentFilters() {
    setState(() {
      account = null;
      accountType = null;
      accNatureOption = [];
      selectedBranches = [];
      startDate = null;
      endDate = null;
    });

    context.read<OwnerReportsCubit>().requestAccountBalanceModel =
        RequestAccountBalanceModel.createDefault();
  }

  void _resetFilter() {
    setState(() {
      startDate = null;
      endDate = null;
      generalLedger = true;
      level = null;
      account = null;
      fromAccount = null;
      toAccount = null;
      accountType = null;
      accNatureOption = [];
      selectedBranches = [];
    });
  }

  // ===========================================================================
  // APPLY FILTER
  // ===========================================================================
  void _applyFilter() {
    if (startDate == null || endDate == null) {
      context.errorToast(
        message: context.l10n.pleaseSelectDateRange,
      );
      return;
    }

    if (!generalLedger) {
      if (level == null) {
        context.errorToast(
          message: context.l10n.pleaseSelectLevel,
        );
        return;
      }
      if (fromAccount == null) {
        context.errorToast(
          message: context.l10n.pleaseSelectFromAccount,
        );
        return;
      }
      if (toAccount == null) {
        context.errorToast(
          message: context.l10n.pleaseSelectToAccount,
        );
        return;
      }
    }

    final cubit = context.read<OwnerReportsCubit>();

    cubit.accountBalanceFilterSelection
      ..startDate = startDate
      ..endDate = endDate
      ..generalLedger = generalLedger
      ..level = level
      ..account = account
      ..fromAccount = fromAccount
      ..toAccount = toAccount
      ..accountType = accountType
      ..accNature = List.of(accNatureOption)
      ..branches = List.of(selectedBranches);

    cubit.requestAccountBalanceModel = cubit.requestAccountBalanceModel
        .copyWith(
          generalLedger: generalLedger,
          fromDate: DateFormat('yyyy-MM-dd').format(startDate!),
          toDate: DateFormat('yyyy-MM-dd').format(endDate!),
          branchNos: selectedBranches.map((e) => e.id).toList(),
          accNature: accNatureOption.map((e) => e.id).toList(),
          accountType: accountType?.id,
          levelNo: level?.id,
          fromAccount: fromAccount?.id,
          toAccount: toAccount?.id,
        );

    widget.onApply?.call(cubit.requestAccountBalanceModel);
    Navigator.of(context).pop();
  }
}
