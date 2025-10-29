import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class CustomProgressBarCard extends StatefulWidget {
 const CustomProgressBarCard({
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
  final String value;
  final String img;
  final int totalSteps;
  final int currentStep;
  final LinearGradient progressGradient;
  final Color backgroundColor;
  final bool loading;
  @override
  State<CustomProgressBarCard> createState() => _ProgressbarWidgetState();
}

class _ProgressbarWidgetState extends State<CustomProgressBarCard> {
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
    return MainCardWidget(
    child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.transparent,
                  child: ClipOval(
                    child: SizedBox(
                        width:40,
                        height:40,
                        child: Assets.images.profile.image()),
                  ),
                ),
                const SizedBox(width: 14),
                // المحتوى المركزي: عنوان + حالة + شريط التقدم
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // السطر الأول: عنوان المشروع (أكبر سمك)
                      const Text(
                        'مشروع الملكية الفكرية',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F1724),
                          height: 1.05,
                        ),
                      ),

                      const SizedBox(height: 6),

                      // سطر الحالة: نقطة صفراء و نص الحالة
                      Row(
                        children: [
                          // النقطة الصفراء
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFF3C94A),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'قيد التنفيذ',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFE0A92F),
                            ),
                          ),
                        ],
                      ),

                      //  const Spacer(),

                      // شريط التقدم + خلفية خفيفة
                      // سنضعه داخل Column لتظهر المسافة كما في الصورة
                      // _ProgressBarWithPercent(progress: progress),

                    ],
                  ),
                ),

                const SizedBox(width: 14),
                SizedBox(
                  width: 40,
                  height: 40,
                  child: Stack(
                    children: [
                      SvgPicture.asset(Assets.svg.frame60811.path,),
                    ],
                  ),
                ),

              ],
            ),
            const SizedBox(height: AppDimens.x5s),
            Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Directionality(
                    textDirection: isArabic ? TextDirection.ltr : TextDirection.ltr,
                    child: StepProgressIndicator(
                      totalSteps: widget.totalSteps,
                      currentStep: widget.currentStep.round()
                          .clamp(0, widget.totalSteps),
                      padding: 0,
                      size: 7,
                      progressDirection: isArabic
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      roundedEdges: const Radius.circular(AppDimens.fXS),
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
               //Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical:0,horizontal: 5),
                  child: SizedBox(
                    child:Text(
                       '${widget.value}اكتمل',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black.withValues(alpha: 0.70),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.02,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  }
}
