import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class CustomProgressBarCard extends StatelessWidget {
  const CustomProgressBarCard({
    required this.value,
    required this.img,
    required this.totalSteps,
    required this.currentStep,
    required this.loading,
    required this.name,
    required this.status,
    this.progressGradient = const LinearGradient(
      colors: [Color(0xFFFF4080), Color(0xFFFFBF1A)],
    ),
    this.backgroundColor = const Color(0xFFFFE6EC),
    super.key, this.onTap,
  });

  final String value;
  final String img;
  final String name;
  final String status;
  final int totalSteps;
  final int currentStep;
  final LinearGradient progressGradient;
  final Color backgroundColor;
  final bool loading;
  final VoidCallback? onTap;

  List<double> _getAdjustedStops(double percent, int colorCount) {
    if (colorCount <= 1) return const [0.0];
    if (percent <= 0) return List.filled(colorCount, 0.0);

    final step = percent / (colorCount - 1);
    return List.generate(colorCount, (index) => index * step);
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;

    final int safeTotalSteps = totalSteps > 0 ? totalSteps : 1;
    final int safeCurrentStep =
    totalSteps > 0 ? currentStep.clamp(0, totalSteps) : 0;

    final double percent =
    totalSteps > 0 ? currentStep / totalSteps : 0.0;

    final gradient = LinearGradient(
      begin: isArabic ? Alignment.topLeft : Alignment.topRight,
      end: isArabic ? Alignment.bottomRight : Alignment.bottomLeft,
      colors: progressGradient.colors,
      stops: _getAdjustedStops(
        percent,
        progressGradient.colors.length,
      ),
    );

    return InkWell(
      onTap:onTap,
      child: MainCardWidget(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---------- Header ----------
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.transparent,
                  child: ClipOval(
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: Assets.images.profile.image(),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: context.labelMedium?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          height: 1.05,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: status == 'closed'
                                  ? const Color(0xFF7FDD53)
                                  : const Color(0xFFF3C94A),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            status,
                            style: context.labelMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: status == 'closed'
                                  ? const Color(0xFF7FDD53)
                                  : const Color(0xFFF3C94A),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              //  const SizedBox(width: 14),
                // more for details
                // InkWell(
                //   onTap:onTap,
                //   child: SizedBox(
                //     width: 40,
                //     height: 40,
                //     child: SvgPicture.asset(
                //       Assets.svg.frame60811.path,
                //     ),
                //   ),
                // ),
              ],
            ),

            const SizedBox(height: AppDimens.x5s),

            /// ---------- Progress ----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: StepProgressIndicator(
                      totalSteps: safeTotalSteps,
                      currentStep: safeCurrentStep,
                      padding: 0,
                      size: 7,
                      progressDirection:
                      isArabic ? TextDirection.rtl : TextDirection.ltr,
                      roundedEdges:
                      const Radius.circular(AppDimens.fXS),
                      selectedGradientColor: gradient,
                      unselectedGradientColor: LinearGradient(
                        begin:
                        isArabic ? Alignment.topLeft : Alignment.topRight,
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
                const SizedBox(width: 8),
                Text(
                  totalSteps > 0 ? '$value%' : '0%',
                  style: context.labelMedium?.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.02,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
