import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/employee_container_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/owner_pagination_request.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_credit_cubit.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_reports_cubit.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/document_container_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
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
  final int perPage = 2;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<OwnerCreditCubit>();

    // Initial load
    cubit.getCreditsRate(showLoader: true);
    cubit.resetDocuments();
    cubit.getDocumentList(perPage: perPage).then((_) {
      // After first page is loaded, check if list is scrollable
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkAndLoadMoreIfNeeded();
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.addListener(() {
        final state = cubit.state;
        if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100 &&
            !state.isLoadingDocument &&
            state.hasMoreDocuments) {
          cubit.getDocumentList(perPage: perPage).then((_) {
            _checkAndLoadMoreIfNeeded();
          });
        }
      });
    });
  }

// This checks if content is smaller than viewport
  void _checkAndLoadMoreIfNeeded() {
    final cubit = context.read<OwnerCreditCubit>();
    if (!_scrollController.hasClients) return;

    if (_scrollController.position.maxScrollExtent <=
        _scrollController.position.viewportDimension &&
        cubit.state.hasMoreDocuments &&
        !cubit.state.isLoadingDocument) {
      cubit.getDocumentList(perPage: perPage).then((_) => _checkAndLoadMoreIfNeeded());
    }
  }

  Color getStatusColor(int? status) {
    switch (status) {
      case 0:
        return const Color(0xffFFBF1A); // review
      case 1:
        return  Colors.green; // accepted
      case 2:
        return  Colors.red;// rejected
      default:
        return const Color(0xFFBDBDBD); // Grey (fallback)
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    // Optional: do not reset documents to keep data when navigating back
    // context.read<OwnerCreditCubit>().resetDocuments();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<OwnerCreditCubit, OwnerCreditState>(
  listener: (context, state) {
    // TODO: implement listener
  },
  builder: (context, state) {
    final documentModel = state.documentModel;
    final creditStatistics = state.creditModel;
    return Column(
      children: [
        // --------- Credits Stats Section ---------
        _buildCreditStats(context, state, creditStatistics),
        const SizedBox(height: 30),

        // --------- Section Header ---------
        _buildSectionHeader(context),
        const SizedBox(height: 15),

        // --------- Document List ---------
        // Use SizedBox for fixed height to avoid layout errors
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.4,
          child: documentModel == null
              ? _ListLoading(context)
              : _buildDocumentList(
            data: documentModel,
            scrollController: _scrollController,
            isLoadingMore:
            state.isLoadingDocument && state.hasMoreDocuments,
          ),
        ),
      ],
    );
  },
);
  }

  Widget _buildCreditStats(BuildContext context, OwnerCreditState state,
      CreditsRateModel? creditStatistics) {
    return Skeletonizer(
      enabled: state.creditStatisticLoading,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IndicatorChart(
                color: const Color(0xFF3CBAB3),
                title: 'مستندات مقبولة',
                value: '${creditStatistics?.data?.acceptedDocs ?? 0}',
              ),
              const SizedBox(height: 20),
              IndicatorChart(
                color: const Color(0xFFFFA726),
                title: 'مستندات معلقة',
                value: '${creditStatistics?.data?.pendingDocs ?? 0}',
              ),
              const SizedBox(height: 20),
              IndicatorChart(
                color: const Color(0xFFE57373),
                title: 'مستندات مرفوضة',
                value: '${creditStatistics?.data?.rejectedDocs ?? 0}',
              ),
            ],
          ),
          SizedBox(
            height: 175,
            width: 175,
            child: Builder(builder: (context) {
              if (state.creditStatisticLoading) {
                return circularChartPlaceholder(context);
              }

              final accepted =
              (creditStatistics?.data?.acceptedPercent ?? 0).toDouble();
              final pending =
              (creditStatistics?.data?.pendingPercent ?? 0).toDouble();
              final rejected =
              (creditStatistics?.data?.rejectedPercent ?? 0).toDouble();

              final hasData = accepted > 0 || pending > 0 || rejected > 0;
              if (!hasData) return const Center(child: Text("لا توجد بيانات حتى الآن"));

              final maxValue = [accepted, pending, rejected]
                  .reduce((a, b) => a > b ? a : b);
              return CircularChart(
                data: [
                  ChartData('مقبولة', accepted == 0 ? 0 : fixSmall(accepted),
                      const Color(0xFF3CBAB3)),
                  ChartData('معلقة', pending == 0 ? 0 : fixSmall(pending),
                      const Color(0xFFFFA726)),
                  ChartData('مرفوضة', rejected == 0 ? 0 : fixSmall(rejected),
                      const Color(0xFFE57373)),
                ],
                centerText: "${maxValue.toStringAsFixed(0)}%",
                innerRadius: '65%',
                textStyle: context.labelSmall!.copyWith(
                    color: context.adaptiveText,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
                cornerStyle: CornerStyle.bothFlat,
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context) {
    return SectionTitleContainerHeader(
      title: 'آخر المستندات',
      subtitle: 'تعرّف على آخر المراجعات ',
      widget: Row(
        children: [
          InkWell(
            onTap: () {
              final cubit = context.read<OwnerCreditCubit>();

              // Reset search list when opening sheet
              cubit.searchDocuments('');

              showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (context) {
                  return FractionallySizedBox(
                    heightFactor: 0.83,
                    child: BlocProvider.value(
                      value: cubit,
                      child: BlocBuilder<OwnerCreditCubit, OwnerCreditState>(
                        builder: (context, state) {
                          return Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                /// Title
                                const Center(
                                  child: Text(
                                    'بحث ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                /// Search field
                                 InputField(
                                   hint: 'ابحث برقم المستند أو النوع أو المنشئ',
                                   onChanged: (value) {
                                     context
                                         .read<OwnerCreditCubit>()
                                         .searchDocuments(value);
                                   },
                                          suffixIconConstraints:
                                          const BoxConstraints(
                                            minWidth: 40,
                                            minHeight: 40,
                                          ),
                                          suffix: InkWell(
                                            onTap: () {
                                            },
                                            child: Container(
                                              margin: EdgeInsets.only(
                                                left: 5,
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
                                          floatingLabelBehavior:
                                          FloatingLabelBehavior
                                              .always,
                                         // controller: controller,
                                        ),

                                const SizedBox(height: 12),
                                const Divider(
                                  color: ThemeColors
                                      .multiDropDownColor,
                                ),

                                /// Results
                                Expanded(
                                  child: state.searchDocuments.isEmpty
                                      ? const Center(
                                    child: Text(
                                      'لا توجد نتائج',
                                      style: TextStyle(fontSize: 14),
                                    ),
                                  )
                                      : ListView.separated(
                                    itemCount: state.searchDocuments.length,
                                    separatorBuilder: (_, __) =>
                                    const SizedBox(height: 6),
                                    itemBuilder: (context, index) {
                                      final item =
                                      state.searchDocuments[index];

                                      return DocumentCard(
                                        documentNumber:
                                        '# ${item.documentNo}',
                                        documentType:
                                        item.documentType ?? '',
                                        createdBy:
                                        item.createdBy ?? '',
                                        status:
                                        item.isApprovedName ?? '',
                                        statusColor:
                                        getStatusColor(item.isApproved),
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
                },
              );
            },

            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: context.adaptiveBackground,
                border: Border.all(color: context.shimmerBase),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: SvgPicture.asset(
                  Assets.svg.icSearch.path,
                  width: 24,
                  height: 24,
                  colorFilter:
                  ColorFilter.mode(context.onSurface, BlendMode.srcIn),
                ),
              ),
            ),
          ),
          const SizedBox(width: 5,),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.adaptiveBackground,
              border: Border.all(color: context.shimmerBase),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: SvgPicture.asset(
                Assets.svg.icSort.path,
                width: 24,
                height: 24,
                colorFilter:
                ColorFilter.mode(context.onSurface, BlendMode.srcIn),
              ),
            ),
          ),
        ],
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
      //shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: data.data.length + (isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < data.data.length) {
          final item = data.data[index];
          if (item == null) return const SizedBox();

          return DocumentCard(
            documentNumber: '# ${item.documentNo}',
            documentType: item.documentType.toString(),
            createdBy: item.createdBy.toString(),
            status: item.isApprovedName.toString(),
            statusColor:getStatusColor(item.isApproved),
            onMorePressed: () {},
          );
        } else {
          // Pagination loader at the bottom
          return const Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(child: CircularProgressIndicator()),
          );
        }
      },
      separatorBuilder: (_, __) => const SizedBox(height: 6),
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
