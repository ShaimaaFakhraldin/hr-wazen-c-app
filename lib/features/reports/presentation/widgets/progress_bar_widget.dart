import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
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
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    final percent = widget.totalSteps == 0
        ? 0.0
        : widget.currentStep / widget.totalSteps;

    final gradient = LinearGradient(
      begin: isArabic ? Alignment.topLeft : Alignment.topRight,
      end: isArabic ? Alignment.bottomRight : Alignment.bottomLeft,
      colors: widget.progressGradient.colors,
      stops: getAdjustedStops(percent, widget.progressGradient.colors.length),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Skeletonizer(
          enabled: widget.loading,
          child: Container(
            padding: const EdgeInsets.all(AppDimens.radiusL),
            decoration: ShapeDecoration(
              color: widget.loading
                  ? Colors.grey.shade300    // ✅ لون ثابت رمادي
                  :context.primary.withValues(alpha: 0.180),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child:
            widget.loading
                ? const SizedBox(width: AppDimens.x2s, height: AppDimens.x2s)
                : SvgPicture.asset(
                    widget.img,
                    width: AppDimens.x2s,
                    height: AppDimens.x2s,

                  ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Skeletonizer(
                enabled: widget.loading,
                child: Text(
                  widget.label,
                  textAlign: isArabic ? TextAlign.end : TextAlign.start,
                  style: const TextStyle(
                    fontSize: AppDimens.fontSize12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: AppDimens.x5s),
              Directionality(
                textDirection: isArabic ? TextDirection.ltr : TextDirection.ltr,
                child: Skeletonizer(
                  enabled: widget.loading,
                  child: StepProgressIndicator(
                    totalSteps: widget.totalSteps,
                    currentStep: widget.currentStep.round()
                        .clamp(0, widget.totalSteps),
                    padding: 0,
                    progressDirection: isArabic
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    roundedEdges: const Radius.circular(AppDimens.spaceSmall10),
                    selectedGradientColor: gradient,
                    unselectedGradientColor: LinearGradient(
                      begin: isArabic ? Alignment.topLeft : Alignment.topRight,
                      end: isArabic
                          ? Alignment.bottomRight
                          : Alignment.bottomLeft,
                      colors: [
                        Colors.pink[50] ?? Colors.pink,
                        Colors.pink[50] ?? Colors.pink,
                      ],
                    ),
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
          padding: const EdgeInsets.only(top: AppDimens.x7s),
          child: SizedBox(
            child:Skeletonizer(
              enabled: widget.loading,
              child: Text(
                widget.value,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black.withValues(alpha: 0.70),
                  fontSize: 12,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.02,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
