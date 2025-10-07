import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports_details/data/model/attendence_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/attendance/empty_report_view.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';

class ReportDetailsCard extends StatelessWidget {
  const ReportDetailsCard({
    required this.detailsModel,
    this.loading = false,
    super.key,
  });

  final AttendenceDetailsDataAttendance? detailsModel;
  final bool loading;

  bool _hasValue(String? value) =>
      value != null && value.trim().isNotEmpty;

  bool _hasBreakValue(String? start, String? end) =>
      _hasValue(start) || _hasValue(end);

  @override
  Widget build(BuildContext context) {
    if (loading) {
      // Show shimmer placeholders for all times/breaks
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(
            4,
                (index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: _shimmerContainer(context),
            )),
      );
    }

    if (detailsModel == null) return const EmptyReportView();

    final firstBreaks = detailsModel!.breaksFirstPeriod ?? [];
    final secondBreaks = detailsModel!.breaksSecondPeriod ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Time A
        if (_hasValue(detailsModel!.timeA))
          _timeContainer(
            context: context,
            label: context.l10n.startFirstPeriod,
            time: detailsModel!.timeA!,
            color: Colors.blue.shade50,
            assetPath: Assets.svg.startWork.path,
          ),

        // First Breaks
        for (var b in firstBreaks)
          if (_hasBreakValue(b.start, b.end))
            _breakTimeContainer(
              context: context,
              label: context.l10n.breakFirstPeriod,
              startTime: b.start ?? '',
              endTime: b.end ?? '',
              color: Colors.blue.shade50,
              assetPath: Assets.svg.startBreak.path,
            ),

        // Time B
        if (_hasValue(detailsModel!.timeB))
          _timeContainer(
            context: context,
            label: context.l10n.endFirstPeriod,
            time: detailsModel!.timeB!,
            color: Colors.green.shade50,
            assetPath: Assets.svg.endWork.path,
          ),

        // Time C
        if (_hasValue(detailsModel!.timeC))
          _timeContainer(
            context: context,
            label: context.l10n.startSecondPeriod,
            time: detailsModel!.timeC!,
            color: Colors.green.shade50,
            assetPath: Assets.svg.startWork.path,
          ),

        // Second Breaks
        for (var b in secondBreaks)
          if (_hasBreakValue(b.start, b.end))
            _breakTimeContainer(
              context: context,
              label: context.l10n.breakSecondPeriod,
              startTime: b.start ?? '',
              endTime: b.end ?? '',
              color: Colors.blue.shade50,
              assetPath: Assets.svg.startBreak.path,
            ),

        // Time D
        if (_hasValue(detailsModel!.timeD))
          _timeContainer(
            context: context,
            label:  context.l10n.endSecondPeriod,
            time: detailsModel!.timeD!,
            color: Colors.green.shade50,
            assetPath: Assets.svg.endWork.path,
          ),
      ],
    );
  }

  // =================== Shimmer Placeholder ===================
  Widget _shimmerContainer(BuildContext context) {
    return MainCardWidget(
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: context.shimmerColor,
              borderRadius: BorderRadius.circular(AppDimens.x5s),
            ),
          ),
          const SizedBox(width: AppDimens.spaceSmall10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 120,
                height: 10,
                color: context.shimmerColor,
                margin: const EdgeInsets.only(bottom: 4),
              ),
              Container(
                width: 60,
                height: 10,
                color: context.shimmerColor,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =================== Time Container ===================
  Widget _timeContainer({
    required String label,
    required String time,
    required Color color,
    required String assetPath,
    required BuildContext context,
  }) {
    return MainCardWidget(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.imgContainerColor,
              borderRadius: BorderRadius.circular(AppDimens.x5s),
            ),
            child: SvgPicture.asset(
              assetPath,
              width: AppDimens.xs,
              height: AppDimens.xs,
              colorFilter: loading
                  ? ColorFilter.mode(context.shimmerColor, BlendMode.srcIn)
                  : null,
            ),
          ),
          const SizedBox(width: AppDimens.spaceSmall10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: '29LT Bukra',
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                time,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: '29LT Bukra',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =================== Break Container ===================
  Widget _breakTimeContainer({
    required String label,
    required String startTime,
    required String endTime,
    required Color color,
    required String assetPath,
    required BuildContext context,
  }) {
    return MainCardWidget(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.imgContainerColor,
              borderRadius: BorderRadius.circular(AppDimens.x5s),
            ),
            child: SvgPicture.asset(
              assetPath,
              width: AppDimens.xs,
              height: AppDimens.xs,
              colorFilter: loading
                  ? ColorFilter.mode(context.shimmerColor, BlendMode.srcIn)
                  : null,
            ),
          ),
          const SizedBox(width: AppDimens.spaceSmall10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontFamily: '29LT Bukra',
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: startTime,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const TextSpan(
                      text: ' : ',
                      style: TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: endTime,
                      style: const TextStyle(
                        color: Color(0xFF8A8A8A),
                        fontSize: 12,
                        fontFamily: '29LT Bukra',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
