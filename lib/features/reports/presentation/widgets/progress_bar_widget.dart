import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:percent_indicator/multi_segment_linear_indicator.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class ProgressbarWidget extends StatefulWidget {
  const ProgressbarWidget({
    required this.label,
    required this.value,
    required this.img,
    required this.totalSteps,
    required this.currentStep,
    super.key,
  });
  final String label;
  final String value;
  final String img;
  final int totalSteps;
  final int currentStep;
  @override
  State<ProgressbarWidget> createState() => _ProgressbarWidgetState();
}

class _ProgressbarWidgetState extends State<ProgressbarWidget> {
  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    return  Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal:10),
                child: Text(widget.label,
                    textAlign: isArabic ? TextAlign.end : TextAlign.start, style:
                const TextStyle(fontSize: AppDimens.fontSize12,
                    color: Colors.black)),
              ),
              const SizedBox(height: AppDimens.radiusS),
              // Directionality(
              //   textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
              //   child: StepProgressIndicator(
              //     totalSteps: widget.totalSteps,
              //     currentStep: widget.currentStep,
              //     fallbackLength: 180,
              //     size: AppDimens.x5s,
              //     padding: 0,
              //
              //     // selectedColor: Colors.yellow,
              //     // unselectedColor: Colors.orange,
              //     roundedEdges: const Radius.circular(AppDimens.spaceSmall10),
              //     selectedGradientColor: const LinearGradient(
              //         begin: Alignment.topRight,
              //         end: Alignment.bottomLeft,
              //         colors: [Color(0xFFFF4080),Color(0xFFFFBF1A),
              //         ]),
              //     unselectedGradientColor: LinearGradient(
              //       begin: Alignment.topRight,
              //       end: Alignment.bottomLeft,
              //       colors: [?Colors.pink[50], ?Colors.pink[50]],
              //     ),
              //
              //   ),
              // ),
              LinearPercentIndicator(
                isRTL: isArabic,
                width: 200,
                lineHeight: 8,
                percent:
                widget.totalSteps == 0 ? 0 : widget.currentStep / widget.totalSteps,
                linearGradient: const LinearGradient(
                  colors: [Color(0xFFFF4080),Color(0xFFFFBF1A)],
                ),
                backgroundColor: Colors.pink.shade50,
                barRadius: const Radius.circular(AppDimens.spaceSmall10),
                animation: true,
              ),
            ],
          ),
          // const Spacer(),
          Padding(
            padding: const EdgeInsets.only(top: AppDimens.x7s),
            child: Text(widget.value,
                style: const TextStyle(fontSize: AppDimens.fontSize12,
                    color: Colors.black,fontWeight: FontWeight.w600)),
          ),                              ],
      );
    }

  }
