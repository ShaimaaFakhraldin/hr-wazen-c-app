import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/employee_container_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_credit_cubit.dart';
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

  // This state variable will now be synced with the Cubit on open
  String selectedValue = "وقت الانشاء";
  final List<String> options = [
    "وقت الانشاء",
    "مستندات مقبوله",
    "مستندات مرفوضه",
    "مستندات قيد المراجعه",
  ];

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
    return BlocBuilder<OwnerCreditCubit, OwnerCreditState>(
      builder: (context, state) {
        return Column(
          children: [
            _buildCreditStats(context, state, state.creditModel),
            const SizedBox(height: 30),
            _buildSectionHeader(context),
            const SizedBox(height: 15),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.4,
              child: (state.isLoadingDocument && state.allDocuments.isEmpty)
                  ? _ListLoading(context)
                  : (state.allDocuments.isEmpty)
                  ? Text("لا توجد مستندات")
                  : _buildDocumentList(
                data: state.documentModel!,
                scrollController: _scrollController,
                isLoadingMore: state.isLoadingDocument && state.hasMoreDocuments,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSectionHeader(BuildContext context) {
    return SectionTitleContainerHeader(
      title: 'آخر المستندات',
      subtitle: 'تعرّف على آخر المراجعات ',
      widget: Row(
        children: [
          // Search Button (kept as per your snippet)
          _buildSearchButton(context),
          const SizedBox(width: 5),
          // Sort Button
          InkWell(
            onTap: () {
              final cubit = context.read<OwnerCreditCubit>();

              // 1. Sync local selectedValue with Cubit's actual filter before opening
              switch (cubit.state.currentFilter) {
                case 1: selectedValue = "مستندات مقبوله"; break;
                case 2: selectedValue = "مستندات مرفوضه"; break;
                case 0: selectedValue = "مستندات قيد المراجعه"; break;
                case null: selectedValue = "وقت الانشاء"; break;
                default: selectedValue = "وقت الانشاء";
              }

              showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (context) {
                  // 2. Use StatefulBuilder to make dropdown change visually inside the sheet
                  return StatefulBuilder(
                    builder: (BuildContext context, StateSetter setModalState) {
                      return FractionallySizedBox(
                        heightFactor: 0.35,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              TwoTextRowWidget(
                                firstText: 'ترتيب حسب',
                                secondText: 'إعادة ضبط',
                                // Note: Assuming TwoTextRowWidget has an onTap for secondText
                              ),
                              CustomDepartmentWidget(
                                selectedValue: selectedValue,
                                title: '',
                                onChanged: (value) {
                                  if (value != null) {
                                    // Update both the modal UI and the parent widget state
                                    setModalState(() => selectedValue = value);
                                    setState(() => selectedValue = value);
                                  }
                                },
                                options: options,
                              ),
                              const Spacer(),
                              PrimaryButton(
                                onPressed: () {
                                  int? filterValue;
                                  switch (selectedValue) {
                                    case "وقت الانشاء": filterValue =null; break;
                                    case "مستندات مقبوله": filterValue = 1; break;
                                    case "مستندات مرفوضه": filterValue = 2; break;
                                    case "مستندات قيد المراجعه": filterValue = 0; break;
                                    default: filterValue = null;
                                  }

                                  cubit.resetDocuments();
                                  cubit.getDocumentList(
                                    perPage: perPage,
                                    isApproved: filterValue,
                                    isRefresh: true,
                                  );
                                  Navigator.pop(context);
                                },
                                text: 'تطبيق',
                              ),
                            ],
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
          return DocumentCard(
            documentNumber: '# ${item.documentNo}',
            documentType: item.documentType.toString(),
            createdBy: item.createdBy.toString(),
            status: item.isApprovedName.toString(),
            statusColor: getStatusColor(item.isApproved),
            onMorePressed: () {},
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
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IndicatorChart(color: const Color(0xFF3CBAB3), title: 'مستندات مقبولة', value: '${creditStatistics?.data?.acceptedDocs ?? 0}'),
              const SizedBox(height: 20),
              IndicatorChart(color: const Color(0xFFFFA726), title: 'مستندات معلقة', value: '${creditStatistics?.data?.pendingDocs ?? 0}'),
              const SizedBox(height: 20),
              IndicatorChart(color: const Color(0xFFE57373), title: 'مستندات مرفوضة', value: '${creditStatistics?.data?.rejectedDocs ?? 0}'),
            ],
          ),
          SizedBox(
            height: 175, width: 175,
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
    return FractionallySizedBox(
      heightFactor: 0.83,
      child: BlocProvider.value(
        value: cubit,
        child: BlocBuilder<OwnerCreditCubit, OwnerCreditState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Center(child: Text('بحث ', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16))),
                  const SizedBox(height: 12),
                  InputField(
                    hint: 'ابحث برقم المستند أو النوع أو المنشئ',
                    onChanged: (v) => cubit.searchDocuments(v),
                    suffix: Icon(Icons.search, color: context.onSurface),
                  ),
                  const Divider(
                    color: ThemeColors
                        .multiDropDownColor,
                  ),
                  Expanded(
                    child: state.searchDocuments.isEmpty
                        ? const Center(child: Text('لا توجد نتائج'))
                        : ListView.separated(
                      itemCount: state.searchDocuments.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 6),
                      itemBuilder: (context, index) {
                        final item = state.searchDocuments[index];
                        return DocumentCard(
                          documentNumber: '# ${item.documentNo}',
                          documentType: item.documentType ?? '',
                          createdBy: item.createdBy ?? '',
                          status: item.isApprovedName ?? '',
                          statusColor: getStatusColor(item.isApproved),
                          onMorePressed: () {},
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
    );
  }
}

Widget _ListLoading(BuildContext context) {
  return ListView.separated(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: 3,
    itemBuilder: (_, __) => Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xffCBCBDC).withAlpha(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(3, (index) {
          final width = index == 2 ? 80.0 : 150.0;
          final height = index == 2 ? 12.0 : 14.0;
          return Container(
            height: height,
            width: width,
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: context.shimmerColor,
              borderRadius: BorderRadius.circular(10),
            ),
          );
        }),
      ),
    ),
    separatorBuilder: (_, __) => const SizedBox(height: 8),
  );
}
