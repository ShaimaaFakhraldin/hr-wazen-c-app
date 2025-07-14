import 'package:flutter/material.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class ProgressbarWidget extends StatefulWidget {
  final String label;
  final String value;
  final String img;
  final int totalSteps;
  final int currentStep;
  const ProgressbarWidget({
    super.key,
    required this.label,
    required this.value,
    required this.img,
    required this.totalSteps,
    required this.currentStep,
  });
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
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset(widget.img,width: 30,height: 30,),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.label, style: const TextStyle(fontSize: 12, color: Colors.black)),
              const SizedBox(height: 6),
              StepProgressIndicator(
                totalSteps: widget.totalSteps,
                currentStep: widget.currentStep,
                fallbackLength: 200,
                size: 8,
                padding: 0,
                selectedColor: Colors.yellow,
                unselectedColor: Colors.orange,
                roundedEdges: const Radius.circular(10),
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
            padding: const EdgeInsets.only(top: 15),
            child: Text(widget.value, style: const TextStyle(fontSize: 12, color: Colors.black,fontWeight: FontWeight.w600)),
          ),                              ],
      );
    }

  }

