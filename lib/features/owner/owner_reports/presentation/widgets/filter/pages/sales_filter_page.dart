import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/filtter_dropdown/generic_multi_filter.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/filtter_dropdown/generic_single_filter.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/buttons/primary_outlined_button.dart';
import 'package:intl/intl.dart';

class SalesFilterPage extends StatefulWidget {
  const SalesFilterPage({super.key, this.onApply});

  final void Function(RequestSalesModel)? onApply;

  @override
  State<SalesFilterPage> createState() => _SalesFilterPageState();
}

class _SalesFilterPageState extends State<SalesFilterPage> {
  DateTime? startDate;
  DateTime? endDate;

  FilterChooseModel? customers;
  FilterChooseModel? salesman;
  FilterChooseModel? sortByFilter;
  FilterChooseModel? selectedPaymentMethod;
  List<FilterChooseModel> selectedBranches = [];

  @override
  void initState() {
    super.initState();

    final cubit = context.read<OwnerReportsCubit>();
    final selection = cubit.salesFilterSelection;
    startDate = selection.startDate;
    endDate = selection.endDate;
    customers = selection.customer;
    salesman = selection.salesman;
    sortByFilter = selection.sort;
    selectedPaymentMethod = selection.paymentMethod;
    selectedBranches = List.of(selection.branches);

    cubit.loadSalesFilter();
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
      buildWhen: (previous, current) {
        return current.maybeWhen(
          salesFilterLoading: () => true,
          salesFilterLoaded: (_) => true,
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
                  salesFilterLoading: () =>
                      const Center(child: CircularProgressIndicator()),
                  salesFilterLoaded: salesFilterLoaded,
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

  Widget salesFilterLoaded(FilterSalesModel filterData) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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

          const Divider(),
          GenericSingleFilter<FilterChooseModel>(title: context.l10n.sortBy,
            items: [
              FilterChooseModel(label: context.l10n.sortNewestFirst, id: 0),
              FilterChooseModel(label: context.l10n.sortOldestFirst, id: 1),
            ],
            initialValue: sortByFilter,
            onChanged: (value) => setState(() => sortByFilter = value),
            itemBuilder: (item) => item,
          ),
          const Divider(),
          GenericSingleFilter<PaymentMethod>(
            title: context.l10n.natureOfPayment,
            items: filterData.paymentMethod,
            initialValue: selectedPaymentMethod,
            onChanged: (value) => setState(() => selectedPaymentMethod = value),
            itemBuilder: (item) => FilterChooseModel(
              label: item.label,
              id: item.value,
            ),
          ),

          const Divider(),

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
          GenericSingleFilter<Customers>(
            title: context.l10n.customer,
            items: filterData.customers,
            initialValue: customers,
            onChanged: (value) => setState(() => customers = value),
            itemBuilder: (customer) => FilterChooseModel(
              label: customer.name,
              id: customer.CstmNo,
            ),
          ),

          const Divider(),
          GenericSingleFilter<Salesmans>(
            title: context.l10n.salesman,
            items: filterData.salesmans,
            initialValue: salesman,
            onChanged: (value) => setState(() => salesman = value),
            itemBuilder: (salesman) => FilterChooseModel(
              label: salesman.name,
              id: salesman.SupNo,
            ),
          ),
        ],
      ),
    );
  }

  void _resetFilter() {
    setState(() {
      startDate = null;
      endDate = null;
      customers = null;
      salesman = null;
      sortByFilter = null;
      selectedPaymentMethod = null;
      selectedBranches = [];
    });
  }

  void _applyFilter() {
    /// Validation
    if (startDate == null || endDate == null) {
      context.errorToast(
        message: context.l10n.pleaseSelectDateRange,
      );
      return;
    }

    final cubit = context.read<OwnerReportsCubit>();

    cubit.salesFilterSelection
      ..startDate = startDate
      ..endDate = endDate
      ..customer = customers
      ..salesman = salesman
      ..sort = sortByFilter
      ..paymentMethod = selectedPaymentMethod
      ..branches = List.of(selectedBranches);

    cubit.requestSalesModel = cubit.requestSalesModel.copyWith(
      reversed: sortByFilter?.id == 1,
      fromDate: DateFormat('yyyy-MM-dd').format(startDate!),
      toDate: DateFormat('yyyy-MM-dd').format(endDate!),
      branchNos: selectedBranches.map((e) => e.id).toList(),
      customerId: customers?.id,
      salesmanId: salesman?.id,
      paymentMethod: selectedPaymentMethod?.id,
    );

    widget.onApply?.call(cubit.requestSalesModel);
    Navigator.of(context).pop();
  }
}
