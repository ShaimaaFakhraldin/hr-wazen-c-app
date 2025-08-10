import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class ProgressbarWidget extends StatefulWidget {
  const ProgressbarWidget({
    required this.label,
    required this.value,
    required this.img,
    required this.totalSteps,
    required this.currentStep,
    this.progressGradient = const LinearGradient(
    colors: [Color(0xFFFF4080), Color(0xFFFFBF1A)],
   ),
  this.backgroundColor = const Color(0xFFFFE6EC), // default pink[50]

  super.key,
  });
  final String label;
  final String value;
  final String img;
  final int totalSteps;
  final int currentStep;
  final LinearGradient progressGradient;
  final Color backgroundColor;
  @override
  State<ProgressbarWidget> createState() => _ProgressbarWidgetState();
}

  class _ProgressbarWidgetState extends State<ProgressbarWidget> {
  List<double> getAdjustedStops(double percent, int colorCount) {
  if (percent == 0) return List.filled(colorCount, 0.0);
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
    return  Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimens.radiusS),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(AppDimens.x5s),
            ),
            child: Image.asset(widget.img,width: AppDimens.xs,
                      height: AppDimens.xs),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.label,
                  textAlign: isArabic ? TextAlign.end : TextAlign.start, style:
              const TextStyle(fontSize: AppDimens.fontSize12,
                  fontWeight: FontWeight.w400, color: Colors.black)),
              const SizedBox(height: AppDimens.radiusS),
              Directionality(
                textDirection: isArabic ? TextDirection.ltr : TextDirection.ltr,
                child: StepProgressIndicator(
                  totalSteps: widget.totalSteps,
                  currentStep: widget.currentStep,
                  fallbackLength: context.screenWidth*.39,
                 // size: AppDimens.x6s,
                  padding: 0,
                  progressDirection:  isArabic ? TextDirection.rtl : TextDirection.ltr,
                  // selectedColor: Colors.yellow,
                  // unselectedColor: Colors.orange,
                  roundedEdges: const Radius.circular(AppDimens.spaceSmall10),
                  selectedGradientColor: gradient,
                  unselectedGradientColor: LinearGradient(
                    begin: isArabic ? Alignment.topLeft : Alignment.topRight,
                    end: isArabic ? Alignment.bottomRight : Alignment.bottomLeft,
                    colors: [?Colors.pink[50], ?Colors.pink[50]],
                  ),

                ),
              ),
              // LinearPercentIndicator(
              //   isRTL: isArabic,
              //   width: 200,
              //   lineHeight: 8,
              //   percent: percent,
              //   linearGradient: gradient,
              //   backgroundColor: widget.backgroundColor,
              //   barRadius: const Radius.circular(AppDimens.spaceSmall10),
              //   animation: true,
              // ),
            ],
          ),
          // const Spacer(),
          Padding(
            padding: const EdgeInsets.only(top: AppDimens.x7s),
            child: SizedBox(
              width: context.screenWidth*.13,
              child: Text(
                widget.value,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: AppDimens.fontSize12,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
            ,
          ),                              ],
      );
    }

  }
