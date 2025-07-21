import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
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
      return  Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              Text(widget.label, style:
              const TextStyle(fontSize: AppDimens.fontSize12,
                  color: Colors.black)),
              const SizedBox(height: AppDimens.radiusS),
              StepProgressIndicator(
                totalSteps: widget.totalSteps,
                currentStep: widget.currentStep,
                fallbackLength: 180,
                size: AppDimens.x5s,
                padding: 0,
                selectedColor: Colors.yellow,
                unselectedColor: Colors.orange,
                roundedEdges: const Radius.circular(AppDimens.spaceSmall10),
                selectedGradientColor: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.yellowAccent, Colors.deepOrange,
                    ]),
                unselectedGradientColor: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [?Colors.pink[50], ?Colors.pink[100]],
                ),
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
