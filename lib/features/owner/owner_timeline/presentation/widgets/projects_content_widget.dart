import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/custom_progress_bar_card.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';


class ProjectsContent extends StatelessWidget {
  const ProjectsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AchievementCard(),
        const SizedBox(height: AppDimens.f5XL),
        const FinancialContainerHeader(
          title: 'النشاط العام',
          subtitle: 'شوف التقدم العام لفريقك بكل وضوح',
          widget: null,
        ),
        const SizedBox(height: AppDimens.f5XL),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.f5XL,
            vertical: AppDimens.fL,
          ),
          decoration: ShapeDecoration(
            color:Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimens.fXL),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x269B9B9B),
                blurRadius: 5,
                spreadRadius: 1,
              )
            ],
          ),
          child: Column(
            children: [
              ProgressbarWidget(
                loading: false,
                label: 'التسويق',
                img: '',
                value: '60%',
                totalSteps: 100,
                currentStep: 60,
              ),
              const SizedBox(height: AppDimens.f2XL),
              ProgressbarWidget(
                loading: false,
                label: 'المبيعات',
                img: '',
                value: '80%',
                totalSteps: 100,
                currentStep: 80,
              ),
              const SizedBox(height: AppDimens.f2XL),
              ProgressbarWidget(
                loading: false,
                label: 'التقنية',
                img: '',
                value: '90%',
                totalSteps: 100,
                currentStep: 90,
                progressGradient: const LinearGradient(
                  colors: [Color(0xFF2FEA9B), Color(0xFF7FDD53)],
                ),
                backgroundColor: const Color(0xFFE8F5E9),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimens.f5XL),
        FinancialContainerHeader(
          title: 'المشاريع',
          subtitle: 'تقدر تتابع حالة المشاريع الحالية',
          widget: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xffCBCBDC)),
              borderRadius:  BorderRadius.circular(10),
            ),
            child: Center(
              child: Assets.svg.icSort.svg(
                width: 24,
                height: 24,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppDimens.f5XL),
        Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: buildSummaryCard(
                title:  'المشاريع النشطة',
                value: '14',
                color: ThemeColors.primary, svgPic: false,
              ),
            ),
            const SizedBox(
              width: 9,
            ),
            Expanded(
              child: buildSummaryCard(
                title: 'المشاريع المغلقة',
                value: '120',
                color: ThemeColors.primary, svgPic: false,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimens.f3XL),
        const CustomProgressBarCard(value: '%56',
            totalSteps: 100,
            currentStep: 65,
            loading: false,
            img: '',
          progressGradient: LinearGradient(
            colors: [Color(0xFF2FEA9B), Color(0xFF7FDD53)],
          ),
          backgroundColor: Color(0xFFF4F4F5),
        )
      ],
    );
  }
}



class ProjectProgressCard extends StatelessWidget {
  const ProjectProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    const double progress = 0.62; // 62%
    final String percentText = '${(progress * 100).round()}%';
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(14, 21, 37, 0.06),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Column(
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
          const SizedBox(height: 6),
          Directionality(
            textDirection:TextDirection.ltr,
            child: StepProgressIndicator(
              totalSteps: 100,
              currentStep: 80,
              padding: 0,
              size: 9,
              progressDirection:
              TextDirection.ltr,
              roundedEdges: const Radius.circular(AppDimens.fXS),
              // selectedGradientColor: gradient,
              unselectedGradientColor: LinearGradient(
                begin: Alignment.topRight,
                end:  Alignment.bottomLeft,
                colors: [
                  Colors.pink[50] ?? Colors.pink,
                  Colors.pink[50] ?? Colors.pink,
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

