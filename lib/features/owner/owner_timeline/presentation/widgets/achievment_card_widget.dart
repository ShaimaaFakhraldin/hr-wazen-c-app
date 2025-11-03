import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';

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
              gradient:  LinearGradient(
                begin: Alignment(0.50, 0.00),
                end: Alignment(0.50, 1.00),
                colors: [context.errorContainer.withValues(alpha: 0.03),
                  context.errorContainer.withValues(alpha: 0.14)
                 // Color(0x59FFF1F1), Color(0xFFFFF0F0)
                ],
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
                            child:Assets.svg.frame2.svg(),)

                      ],
                    ),
                  ),
                  const SizedBox(width: AppDimens.fXS),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text(
                          'مشروع أضواء البيان',
                          style: context.labelMedium?.copyWith(
                            //color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -0.32,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          'تم أنجاز 98% من المهام قبل الموعد المحدد.',
                          style: context.labelMedium?.copyWith(
                           // color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Rubik-Medium',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                  color:context.primary.withValues(alpha: 0.01),
                    width: 20,
                    height: 20,
                    child: Stack(
                      children: [
                        Positioned(
                            left: 0,
                            top: -5,
                            child:Assets.svg.closeSmall.svg(
                              colorFilter: ColorFilter.mode(
                                context.onSurface, // بيتغيّر تلقائي حسب الثيم
                                BlendMode.srcIn,
                              ),
                            ))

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
                          child:Assets.svg.kidStar.svg(
                            colorFilter: ColorFilter.mode(
                              context.onSurface, // بيتغيّر تلقائي حسب الثيم
                              BlendMode.srcIn,
                            )
                          )

                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppDimens.fXS),
                 Expanded(
                  child: Text(
                    'تذكّر إن هذا الإنجاز ما جا صدفة، هو نتيجة فريق متحمّس وقيادة تعرف وين تودّيهم 👏',
                    style: context.labelMedium?.copyWith(
                     // color: Colors.black,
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