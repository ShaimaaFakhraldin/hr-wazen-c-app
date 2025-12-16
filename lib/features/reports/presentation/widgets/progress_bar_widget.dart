import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class ProgressbarWidget extends StatefulWidget {
  ProgressbarWidget({
    required this.label,
    required this.value,
    required this.img,
    required this.totalSteps,
    required this.currentStep,
    required this.loading,
    this.progressGradient = const LinearGradient(
      colors: [Color(0xFFFF4080), Color(0xFFFFBF1A)],
    ),
    this.backgroundColor = const Color(0xFFFFE6EC),

    super.key,
  });

  final String label;
  final String value;
  final String img;
  final int totalSteps;
  final int currentStep;
  final LinearGradient progressGradient;
  final Color backgroundColor;
  bool loading;

  @override
  State<ProgressbarWidget> createState() => _ProgressbarWidgetState();
}

class _ProgressbarWidgetState extends State<ProgressbarWidget> {
  List<double> getAdjustedStops(double percent, int colorCount) {
    if (percent == 0) return List.filled(colorCount, 0);
    final step = percent / (colorCount - 1);
    return List.generate(colorCount, (index) => index * step);
  }

  @override
  Widget build(BuildContext context) {
    final int safeTotalSteps = widget.totalSteps > 0 ? widget.totalSteps : 1;
    final int safeCurrentStep =
    widget.totalSteps > 0 ? widget.currentStep.clamp(0, widget.totalSteps) : 0;
    final percent = widget.totalSteps == 0
        ? 0.0
        : widget.currentStep / widget.totalSteps;

    final gradient = LinearGradient(
      begin: context.isArabic ? Alignment.topLeft : Alignment.topRight,
      end: context.isArabic ? Alignment.bottomRight : Alignment.bottomLeft,
      colors: widget.progressGradient.colors,
      stops: getAdjustedStops(percent, widget.progressGradient.colors.length),
    );
    final bgColor=[widget.backgroundColor,widget.backgroundColor];
    return
      widget.img==''
          ?Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.label,
                  textAlign: context.isArabic ? TextAlign.end : TextAlign.start,
                  style: context.labelMedium?.copyWith(
                    fontSize: AppDimens.fL,
                    fontWeight: FontWeight.w600,
                    //color: Colors.black,
                    letterSpacing: 0.02,
                  ),
                ),
                const SizedBox(height: AppDimens.x5s),
                Directionality(
                  textDirection: context.isArabic ? TextDirection.ltr : TextDirection.ltr,
                  child: StepProgressIndicator(
                    totalSteps: safeTotalSteps,
                    currentStep: safeCurrentStep,
                    padding: 0,
                    size: 7,
                    progressDirection: context.isArabic
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    roundedEdges: const Radius.circular(AppDimens.fXS),
                    selectedGradientColor: gradient,
                    unselectedGradientColor: LinearGradient(
                      begin: context.isArabic ? Alignment.topLeft : Alignment.topRight,
                      end: context.isArabic
                          ? Alignment.bottomRight
                          : Alignment.bottomLeft,
                      colors: [
                        Colors.pink[50] ?? Colors.pink,
                        Colors.pink[50] ?? Colors.pink,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(top: AppDimens.f3XL),
            child: SizedBox(
              child:Text(
                '${widget.value}%',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                textAlign: TextAlign.center,
                style: context.labelMedium?.copyWith(
                 // color: Colors.black.withValues(alpha: 0.70),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.02,
                ),
              ),
            ),
          ),
        ],
      )
          :Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(AppDimens.x4s),
          decoration: ShapeDecoration(
            color: widget.loading
                ? context.shimmerColor
                : context.primary.withValues(alpha: 0.180),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: widget.loading
              ? const SizedBox(width: AppDimens.x2s, height: AppDimens.x2s)
              : SvgPicture.asset(
                  widget.img,
                  width: AppDimens.x2s,
                  height: AppDimens.x2s,
                ),
        ),

        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.label,
                textAlign: context.isArabic ? TextAlign.end : TextAlign.start,
                style: context.labelMedium?.copyWith(
                  fontSize: AppDimens.fM,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: AppDimens.x5s),
              Directionality(
                textDirection: context.isArabic
                    ? TextDirection.ltr
                    : TextDirection.ltr,
                child: StepProgressIndicator(
                  totalSteps: safeTotalSteps,
                  currentStep: safeCurrentStep,
                  padding: 0,
                  progressDirection: context.isArabic
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  roundedEdges: const Radius.circular(AppDimens.fXS),
                  selectedGradientColor: gradient,
                  unselectedGradientColor: LinearGradient(
                    begin: context.isArabic
                        ? Alignment.topLeft
                        : Alignment.topRight,
                    end: context.isArabic
                        ? Alignment.bottomRight
                        : Alignment.bottomLeft,
                    colors:bgColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Padding(
          padding: const EdgeInsets.only(top: AppDimens.fL),
          child: SizedBox(
            child: Text(
              '${widget.value}%',
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: context.labelMedium?.copyWith(
                color: context.labelMedium?.color?.withValues(alpha: 0.70),
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.02,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
