import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';


class ProjectsContent extends StatelessWidget {
  const ProjectsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AchievementCard(),
        const SizedBox(height: AppDimens.f5XL),

        const Text(
          'النشاط العام',
          textAlign: TextAlign.right,
          style: TextStyle(
            color: Color(0xFF15131F),
            fontSize: 18,
            fontFamily: 'Rubik',
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          'شوف التقدم العام لفريقك بكل وضوح',
          style: TextStyle(
            color: Colors.black.withOpacity(0.5),
            fontSize: 13,
            fontFamily: 'Rubik',
            fontWeight: FontWeight.w500,
          ),
        ),
        //progress card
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
      ],
    );
  }
}

class AchievementCard extends StatelessWidget {
  const AchievementCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      child: Column(
        children: [
          //red card
        Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: ShapeDecoration(
          gradient: const LinearGradient(
            begin: Alignment(0.50, 0.00),
            end: Alignment(0.50, 1.00),
            colors: [Color(0x59FFF1F1), Color(0xFFFFF0F0)],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
         crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 40,
              height: 40,
              child: Stack(
                children: [
                  Positioned(
                      left: 0,
                      bottom: 0,
                      // top: 1,
                    child:SvgPicture.asset(Assets.svg.frame2.path,)

                  ),
                ],
              ),
            ),
            const SizedBox(width: AppDimens.fXS),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'مشروع أضواء البيان',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.32,
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    'تم أنجاز 98% من المهام قبل الموعد المحدد.',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontFamily: 'Rubik',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 20,
              height: 20,
              child: Stack(
                children: [
                  Positioned(
                  left: 0,
                  top: -5,
                      child:SvgPicture.asset(Assets.svg.closeSmall.path,)

                  ),
                ],
              ),
            ),
          ]
        ),),
          const SizedBox(height: AppDimens.f3XL),
          //secend row
          Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: Stack(
                    children: [
                      Positioned(
                          left: 0,
                          bottom: 0,
                          // top: 1,
                          child:SvgPicture.asset(Assets.svg.kidStar.path,)

                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppDimens.fXS),
                const Expanded(
                  child: Text(
                    'تذكّر إن هذا الإنجاز ما جا صدفة، هو نتيجة فريق متحمّس وقيادة تعرف وين تودّيهم 👏',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.32,
                    ),
                  ),
                ),
              ]
          )
        ],
      ),
    );
  }
}
