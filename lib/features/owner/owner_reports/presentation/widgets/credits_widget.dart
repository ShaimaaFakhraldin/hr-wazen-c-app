import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/employee_container_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_form.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_credit_cubit.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_credit_state.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/document_container_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/two_text_row_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/alert_department_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CreditsWidget extends StatefulWidget {
  const CreditsWidget({super.key});

  @override
  State<CreditsWidget> createState() => _CreditsWidgetState();
}

class _CreditsWidgetState extends State<CreditsWidget> {
  final ScrollController _scrollController = ScrollController();
  final int perPage = 15;

  String selectedFilterKey = "all";
  Map<String, String> get optionsMap => {
    "all": context.l10n.sortByDate,
    "accepted": context.l10n.documentsAccepted,
    "rejected": context.l10n.documentsRejected,
    "pending": context.l10n.documentsPending,
  };

  @override
  void initState() {
    super.initState();
    final cubit = context.read<OwnerCreditCubit>();

    cubit.getCreditsRate(showLoader: true);
    cubit.resetDocuments();
    cubit.getDocumentList(perPage: perPage);

    _scrollController.addListener(() {
      final state = cubit.state;
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100 &&
          !state.isLoadingDocument &&
          state.hasMoreDocuments) {
        cubit.getDocumentList(perPage: perPage, isApproved: state.currentFilter);
      }
    });
  }

  Color getStatusColor(int? status) {
    switch (status) {
      case 0: return const Color(0xffFFBF1A);
      case 1: return Colors.green;
      case 2: return Colors.red;
      default: return const Color(0xFFBDBDBD);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OwnerCreditCubit, OwnerCreditState>(
  listener: (context, state) {
    if (state.error != null) {
      context.errorToast(message: state.error!);

    }
    if (state.success != null) {
      context.successToast(message: state.success!);
      context.read<OwnerCreditCubit>().clearMessages();
    }
  },
  child: BlocBuilder<OwnerCreditCubit, OwnerCreditState>(
      builder: (context, state) {
        return Column(
          children: [
            _buildCreditStats(context, state, state.creditModel),
            const SizedBox(height: 30),
            _buildSectionHeader(context),
            const SizedBox(height: 15),
            // SizedBox(
            //   height: MediaQuery.of(context).size.height * 0.4,
            //   child: (state.isLoadingDocument && state.allDocuments.isEmpty)
            //       ? _ListLoading(context)
            //       : (state.allDocuments.isEmpty)
            //       ? Text(context.l10n.noDocuments)
            //       : _buildDocumentList(
            //     data: state.documentModel!,
            //     scrollController: _scrollController,
            //     isLoadingMore: state.isLoadingDocument && state.hasMoreDocuments || state.isLoadingDocumentStatus,
            //   ),
            // ),
            // Inside CreditsWidget -> build -> BlocBuilder
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.4,
              child: Skeletonizer(
                // Trigger skeleton when either loading the list OR updating a status
                enabled: state.isLoadingDocumentStatus || (state.isLoadingDocument && state.allDocuments.isEmpty),
                child: (state.allDocuments.isEmpty && !state.isLoadingDocument)
                    ? Center(child: Text(context.l10n.noDocuments))
                    : _buildDocumentList(
                  // While status is updating, we show the current documents as skeletons
                  data: state.documentModel ?? _dummyData(),
                  scrollController: _scrollController,
                  isLoadingMore: state.isLoadingDocument && state.hasMoreDocuments,
                ),
              ),
            ),
          ],
        );
      },
    ),
);
  }

  Widget _buildSectionHeader(BuildContext context) {
    return SectionTitleContainerHeader(
      title: context.l10n.latestDocumentsTitle,
      subtitle: context.l10n.latestDocumentsSubtitle,
      widget: Row(
        children: [
          _buildSearchButton(context),
          const SizedBox(width: 5),
          InkWell(
            onTap: () {
              final cubit = context.read<OwnerCreditCubit>();
              final int? currentFilterValue = cubit.state.currentFilter;

              setState(() {
                if (currentFilterValue == 1) {
                  selectedFilterKey = "accepted";
                } else if (currentFilterValue == 2) {
                  selectedFilterKey = "rejected";
                } else if (currentFilterValue == 0 && currentFilterValue != null) {
                  selectedFilterKey = "pending";
                } else {
                  selectedFilterKey = "all";
                }
              });

              showModalBottomSheet<void>(
                context: context,
                useSafeArea: true,
                isScrollControlled: true,
                builder: (context) {
                  return StatefulBuilder(
                    builder: (BuildContext context, StateSetter setModalState) {
                      return SafeArea(
                        child: FractionallySizedBox(
                          heightFactor: 0.35,
                          
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TwoTextRowWidget(
                                  firstText: context.l10n.sortBy,
                                  secondText: context.l10n.reset,
                                  onTapSecond: () {
                                    cubit.applyFilter(null, perPage);
                                    Navigator.pop(context);
                                  },
                                ),
                                const SizedBox(height: 10),
                                CustomDepartmentWidget(
                                 // selectedValue: selectedValue,
                                  selectedValue: optionsMap[selectedFilterKey]!,
                                  title: '',
                                  onChanged: (translatedValue) {
                                    final key = optionsMap.entries
                                        .firstWhere((element) => element.value == translatedValue)
                                        .key;
                                    setModalState(() => selectedFilterKey = key);
                                    setState(() => selectedFilterKey = key);
                                  },
                                  options: optionsMap.values.toList(),
                                ),
                                const Spacer(),
                                PrimaryButton(
                                  onPressed: () {
                                    int? filterValue;
                                    if (selectedFilterKey == "accepted") filterValue = 1;
                                    else if (selectedFilterKey == "rejected") filterValue = 2;
                                    else if (selectedFilterKey == "pending") filterValue = 0;
                                    else filterValue = null;
                        
                                    cubit.applyFilter(filterValue, perPage);
                                    Navigator.pop(context);
                                  },
                                  text: context.l10n.apply,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
            child: _iconContainer(context, Assets.svg.icSort.path),
          ),
        ],
      ),
    );
  }
  // --- Helper Widgets to keep code clean ---

  Widget _buildSearchButton(BuildContext context) {
    return InkWell(
      onTap: () {
        final cubit = context.read<OwnerCreditCubit>();
        cubit.searchDocuments('');
        showModalBottomSheet(
          useSafeArea: true,
          context: context,
          isScrollControlled: true,
          builder: (context) => _buildSearchSheet(context, cubit),
        );
      },
      child: _iconContainer(context, Assets.svg.icSearch.path),
    );
  }

  Widget _iconContainer(BuildContext context, String assetPath) {
    return Container(
      width: 40, height: 40,
      decoration: BoxDecoration(
        color: context.adaptiveBackground,
        border: Border.all(color: context.shimmerBase),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: SvgPicture.asset(
          assetPath, width: 24, height: 24,
          colorFilter: ColorFilter.mode(context.onSurface, BlendMode.srcIn),
        ),
      ),
    );
  }

  Widget _buildDocumentList({
    required DocumentModel data,
    required ScrollController scrollController,
    required bool isLoadingMore,
  }) {
    return ListView.separated(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: data.data.length + (isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < data.data.length) {
          final item = data.data[index]!;
          final isPending = item.isApproved == 0;
          return DocumentCard(
            documentNumber: '# ${item.documentNo}',
            documentType: item.documentType.toString(),
            createdBy: item.createdBy.toString(),
            status: item.isApprovedName.toString(),
            statusColor: getStatusColor(item.isApproved),
            onMorePressed: isPending
                ? () => _showActionMenu(context, int.parse(item.id.toString()))
                : null,
          );
        }
        return const Padding(padding: EdgeInsets.all(8.0), child: Center(child: CircularProgressIndicator()));
      },
      separatorBuilder: (_, __) => const SizedBox(height: 6),
    );
  }

  // Statistics UI
  Widget _buildCreditStats(BuildContext context, OwnerCreditState state, CreditsRateModel? creditStatistics) {
    return Skeletonizer(
      enabled: state.creditStatisticLoading,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IndicatorChart(color: const Color(0xFF3CBAB3), title: context.l10n.documentsAccepted, value: '${creditStatistics?.data?.acceptedDocs ?? 0}'),
              const SizedBox(height: 16),
              IndicatorChart(color: const Color(0xFFFFA726), title: context.l10n.documentsPending, value: '${creditStatistics?.data?.pendingDocs ?? 0}'),
              const SizedBox(height: 16),
              IndicatorChart(color: const Color(0xFFE57373), title: context.l10n.documentsRejected, value: '${creditStatistics?.data?.rejectedDocs ?? 0}'),
            ],
          ),
          const SizedBox(width: 10),
          SizedBox(
            height: 160, width: 160,
            child: state.creditStatisticLoading
                ? circularChartPlaceholder(context)
                : _buildCircularChart(context, creditStatistics),
          ),
        ],
      ),
    );
  }

  Widget _buildCircularChart(BuildContext context, CreditsRateModel? stats) {
    final accepted = (stats?.data?.acceptedPercent ?? 0).toDouble();
    final pending = (stats?.data?.pendingPercent ?? 0).toDouble();
    final rejected = (stats?.data?.rejectedPercent ?? 0).toDouble();
    if (accepted == 0 && pending == 0 && rejected == 0) return const Center(child: Text("لا توجد بيانات"));

    final maxValue = [accepted, pending, rejected].reduce((a, b) => a > b ? a : b);
    return CircularChart(
      data: [
        ChartData('مقبولة', accepted == 0 ? 0 : fixSmall(accepted), const Color(0xFF3CBAB3)),
        ChartData('معلقة', pending == 0 ? 0 : fixSmall(pending), const Color(0xFFFFA726)),
        ChartData('مرفوضة', rejected == 0 ? 0 : fixSmall(rejected), const Color(0xFFE57373)),
      ],
      centerText: "${maxValue.toStringAsFixed(0)}%",
      innerRadius: '65%',
      textStyle: context.labelSmall!.copyWith(color: context.adaptiveText, fontSize: 20, fontWeight: FontWeight.bold),
      cornerStyle: CornerStyle.bothFlat,
    );
  }

  Widget _buildSearchSheet(BuildContext context, OwnerCreditCubit cubit) {
    return SafeArea(
      child: FractionallySizedBox(
        heightFactor: 0.83,
        child: BlocProvider.value(
          value: cubit,
          child: BlocBuilder<OwnerCreditCubit, OwnerCreditState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                     Center(child: Text(context.l10n.search, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16))),
                    const SizedBox(height: 12),
                    InputField(
                      hint: context.l10n.searchNoOrLetter,
                      onChanged: (v) => cubit.searchDocuments(v), suffixIconConstraints:
                    const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),
                      suffix: Container(
                        margin: EdgeInsets.only(
                            left: 5,
                            right: 5
                        ),
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: context
                              .adaptiveContainerIconColor,
                          //border: Border.all(color: context.shimmerBase),
                          borderRadius:
                          BorderRadius.circular(
                            10,
                          ),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            Assets
                                .svg
                                .icSearch
                                .path,
                            width: 24,
                            height: 24,
                          ),
                        ),
                      ),
      
                    ),
                    const Divider(
                      color: ThemeColors
                          .multiDropDownColor,
                    ),
                    Expanded(
                      child: state.searchDocuments.isEmpty
                          ?  Center(child: Text(context.l10n.noDocuments))
                          : ListView.separated(
                        itemCount: state.searchDocuments.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 6),
                        itemBuilder: (context, index) {
                          final item = state.searchDocuments[index];
                          final isPending = item.isApproved == 0;
                          return DocumentCard(
                            documentNumber: '# ${item.documentNo}',
                            documentType: item.documentType ?? '',
                            createdBy: item.createdBy ?? '',
                            status: item.isApprovedName ?? '',
                            statusColor: getStatusColor(item.isApproved),
                            onMorePressed: isPending
                                ? () => _showActionMenu(context, int.parse(item.id.toString()))
                                : null,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

DocumentModel _dummyData() {
  return DocumentModel(
    data: List.generate(
      5,
          (index) => DocumentModelData(
        id: index,
        documentNo: 0000,
        documentType: "Loading Type",
        createdBy: "Loading User",
        isApprovedName: "Pending",
       // isApproved: 0,
      ),
    ),
  );
}
void _showActionMenu(BuildContext context, int documentId) {
  final cubit = context.read<OwnerCreditCubit>();

  showModalBottomSheet(
    context: context,
    // IMPORTANT: useSafeArea should be true to respect the top/bottom boundaries
    useSafeArea: true,
    // This allows the sheet to calculate its height based on content + padding
    isScrollControlled: true,
    backgroundColor: context.surface, // Ensure it matches your theme
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) {
      return SafeArea( // <--- This is the key. It forces content ABOVE the buttons
        bottom: true,
        child: Padding(
          // Use symmetric horizontal and a specific top padding
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Wrap content height
            children: [
              // Drag Handle
              Container(
                width: 32, height: 4,
                decoration: BoxDecoration(
                  color: context.shimmerBase,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                context.l10n.chooseAction,
                style: context.labelMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              ListTile(
                leading: const Icon(Icons.check_circle_outline, color: Colors.green),
                title: Text(context.l10n.accept),
                onTap: () {
                  cubit.updateDocumentStatus(DocumentForm(id: documentId, action: 'approve'));
                  Navigator.pop(context);
                },
              ),

              ListTile(
                leading: const Icon(Icons.cancel_outlined, color: Colors.red),
                title: Text(context.l10n.reject),
                onTap: () {
                  cubit.updateDocumentStatus(DocumentForm(id: documentId, action: 'reject'));
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}