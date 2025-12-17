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
  int currentPage = 1;
  bool isLoading = false;
  bool hasMore = true;
  Future<void> fetchData({bool isRefresh = false}) async {
    if (isLoading) return;
    if (isRefresh) {
      currentPage = 1;
      hasMore = true;
     // items?.clear();
    }
    await context.read<OwnerCreditCubit>().getDocumentList(
        OwnerPaginationRequest(
            perPage: 15,
            page: currentPage,
            isApproved:null
        ));
    isLoading = true;
  }

  @override
  void initState() {
    context.read<OwnerCreditCubit>().getCreditsRate(showLoader: true);

      fetchData();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final state = context.watch<OwnerCreditCubit>().state;
    final bool isRateLoading = state.creditStatisticLoading;
    final bool isDocLoading = state.isLoadingDocument;

    final DocumentModel? documentModel = state.documentModel;
    final CreditsRateModel? creditStatistics =
        state.creditModel;

    return Column(
      children: [
        Skeletonizer(
          enabled: isRateLoading,
           child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IndicatorChart(
                    color: Color(0xFF3CBAB3), // Teal for مبيعات
                    title: 'مستندات مقبولة',
                     value: '${creditStatistics?.data!.acceptedDocs ?? 0}'),
                  const SizedBox(
                    height: 20,
                  ),
                  IndicatorChart(
                    color: Color(0xFFFFA726), // Orange for استثمار
                    title: 'مستندات معلقة',
                    value: '${creditStatistics?.data!.pendingDocs ?? 0}'),
                  const SizedBox(
                    height: 20,
                  ),
                  IndicatorChart(
                    color: Color(0xFFE57373), // Red for أخرى
                    title: 'مستندات مرفوضة',
                    value: '${creditStatistics?.data!.rejectedDocs ?? 0}')
                ],
              ),
              //  SizedBox(width: 10,),
              SizedBox(
                height: 175,
                width: 175,
                child: Builder(

                  builder: (context) {

                    if (isRateLoading) {
                      return circularChartPlaceholder(
                        context,
                      );
                    }
                    final accepted = (creditStatistics?.data?.acceptedPercent ?? 0).toDouble();
                    final pending = (creditStatistics?.data?.pendingPercent ?? 0).toDouble();
                    final rejected = (creditStatistics?.data?.rejectedPercent ?? 0).toDouble();

                    final hasData =
                        accepted > 0 || pending > 0 || rejected > 0;

                    if (!hasData) {
                      return const Center(
                        child: Text(
                          "لا توجد بيانات حتى الآن",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }
                    final maxValue = [accepted, rejected, pending]
                        .reduce((a, b) => a > b ? a : b);
                    return CircularChart(
                      data: [
                        ChartData('مقبولة',  accepted==0? 0:fixSmall(accepted), Color(0xFF3CBAB3)),
                        ChartData('معلقة', pending == 0 ? 0 :fixSmall(pending), Color(0xFFFFA726)),
                        ChartData('مرفوضة',rejected==0?0: fixSmall(rejected), Color(0xFFE57373)),
                      ],
                      centerText: "${maxValue.toStringAsFixed(0)}%",
                      innerRadius: '65%',
                      textStyle: context.labelSmall!.copyWith(
                        color: context.adaptiveText,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      cornerStyle: CornerStyle.bothFlat,
                    );
                  }
                ),
              ),
            ],
                   ),
         ),
        SizedBox(
          height: 30,
        ),
        SectionTitleContainerHeader(
          title: 'آخر المستندات',
          subtitle: 'تعرّف على آخر المراجعات ',
          widget: Row(
            children: [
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
                    Assets.svg.icSearch.path,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      context.onSurface,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 10,
              ),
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
                    colorFilter: ColorFilter.mode(
                      context.onSurface,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        isDocLoading?
        _ListLoading(context):
        _buildList(documentModel)
      ],
    );
  }
}
Widget _buildList(DocumentModel? data){
  if (data?.data == null || data!.data.isEmpty) {
    return const Center(child: Text('No Data'));
  }
  return ListView.separated(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: data.data.length,
    itemBuilder: (context, index) {
      var item=data.data[index];
      return DocumentCard(
        documentNumber: '# ${item!.documentNo.toString()} ',
        documentType: item.documentType.toString(),
        createdBy: item.createdBy.toString(),
        status: 'قيد المراجعة',
        statusColor: Color(0xffFFBF1A),
        onMorePressed: () {},
      );
    },
    separatorBuilder: (BuildContext context, int index) => SizedBox(
      height: 6,
    ),
  );
}


Widget _ListLoading( BuildContext context){
 return ListView.separated(
   shrinkWrap: true,
   physics: NeverScrollableScrollPhysics(),
   itemCount: 3,
   itemBuilder: (_, __) => Container(
     decoration: BoxDecoration(
       borderRadius: BorderRadius.circular(16),
       border: Border.all(
         color: const Color(0xffCBCBDC).withAlpha(50),
       ),
     ),
     child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         Container(
           height: 14,
           width: 150,
           decoration: BoxDecoration(
             color: context.shimmerColor,
             borderRadius: BorderRadius.circular(10),
           ),
           margin: EdgeInsets.all( 10),
         ),
        // SizedBox(height: 5,),
         Container(
           height: 14,
           width: 150,
           decoration: BoxDecoration(
             color: context.shimmerColor,
             borderRadius: BorderRadius.circular(10),
           ),
           margin: EdgeInsets.all( 10),
         ),
         // SizedBox(height: 5,),
          Container(
           height: 12,
           width: 80,
           decoration: BoxDecoration(
             color: context.shimmerColor,
             borderRadius: BorderRadius.circular(10),
           ),
            margin: EdgeInsets.all( 10),
         ),
       //  SizedBox(height: 5,),
       ],
     ),
   ),
   separatorBuilder: (_, __) => SizedBox(height: 8),
 );
}