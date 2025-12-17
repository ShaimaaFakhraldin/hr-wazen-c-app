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

     context.read<OwnerCreditCubit>()
    ..getCreditsRate(showLoader: true)
    ..getDocumentList(perPage: perPage);

    _scrollController.addListener(() {
      final cubitState = context.read<OwnerCreditCubit>().state;
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200 &&
          !cubitState.isLoadingDocument &&
          cubitState.hasMoreDocuments) {
        context.read<OwnerCreditCubit>().getDocumentList(perPage: perPage);
      }
    });

  }

  @override
  void dispose() {
    context.read<OwnerCreditCubit>().resetDocuments();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<OwnerCreditCubit>().state;

    final documentModel = state.documentModel;
    final creditStatistics = state.creditModel;

    return Column(
      children: [
        // --------- Credits Section ---------
        Skeletonizer(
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
                child: Builder(
                  builder: (context) {
                    if (state.creditStatisticLoading) return circularChartPlaceholder(context);

                    final accepted =
                    (creditStatistics?.data?.acceptedPercent ?? 0).toDouble();
                    final pending =
                    (creditStatistics?.data?.pendingPercent ?? 0).toDouble();
                    final rejected =
                    (creditStatistics?.data?.rejectedPercent ?? 0).toDouble();

                    final hasData = accepted > 0 || pending > 0 || rejected > 0;
                    if (!hasData) return const Center(child: Text("لا توجد بيانات حتى الآن"));

                    final maxValue = [accepted, pending, rejected].reduce((a, b) => a > b ? a : b);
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
                      textStyle: context.labelSmall!
                          .copyWith(color: context.adaptiveText, fontSize: 20, fontWeight: FontWeight.bold),
                      cornerStyle: CornerStyle.bothFlat,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),

        SectionTitleContainerHeader(
          title: 'آخر المستندات',
          subtitle: 'تعرّف على آخر المراجعات ',
          widget: Row(
            children: [
              for (final icon in [Assets.svg.icSearch.path, Assets.svg.icSort.path])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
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
                        icon,
                        width: 24,
                        height: 24,
                        colorFilter:
                        ColorFilter.mode(context.onSurface, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 15),

        // --------- Document List ---------
        RefreshIndicator(
          onRefresh: () async {
            context.read<OwnerCreditCubit>().resetDocuments();
            await context.read<OwnerCreditCubit>().getDocumentList(isRefresh: true, perPage: perPage);
          },
          child: documentModel == null || documentModel.data.isEmpty
              ? _ListLoading(context)
              : _buildList(
            data: documentModel,
            scrollController: _scrollController,
            isLoadingMore: state.isLoadingDocument && state.hasMoreDocuments,
          ),
        ),
      ],
    );
  }
}


Widget _buildList({
  required DocumentModel data,
  required ScrollController scrollController,
  required bool isLoadingMore,
}) {
  return ListView.separated(
    controller: scrollController,
    shrinkWrap: true,
    physics: const AlwaysScrollableScrollPhysics(),
    itemCount: data.data.length ,
      itemBuilder: (context, index) {
        if (index < data.data.length) {
          final item = data.data[index];
          if (item == null) return const SizedBox(); // skip null items

          return DocumentCard(
            documentNumber: '# ${item.documentNo}',
            documentType: item.documentType.toString(),
            createdBy: item.createdBy.toString(),
            status: item.isApprovedName.toString(),
            statusColor: const Color(0xffFFBF1A),
            onMorePressed: () {},
          );
        } else {
          // Loading indicator for pagination
          return const Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(child: CircularProgressIndicator()),
          );
        }
      },

    separatorBuilder: (_, __) => const SizedBox(height: 6),
  );
}

Widget _ListLoading(BuildContext context) {
  return ListView.separated(
    shrinkWrap: true    ,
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
