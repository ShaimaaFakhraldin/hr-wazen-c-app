import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class HomeMainView extends StatelessWidget {
  const HomeMainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppDimens.radiusXXXL),
          topRight: Radius.circular(AppDimens.radiusXXXL),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppDimens.spaceSmall20,),
          InkWell(
            onTap: () {},
            child: _buildSectionTitle('مهام اليوم', 'عرض الجميع'),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          TaskCard(
            task: SampleData.getTasksForDate(DateTime.now())[0],
            onTap: () {
              getIt<ActionsCubit>().navigat();
            },
          ),
          const SizedBox(height: AppDimens.spaceSmall20,),
          InkWell(
            onTap: () {},
            child: _buildSectionTitle(
              'الفعاليات القادمة',
              'عرض الجميع',
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          SizedBox(
            height:context.screenHeight < 700 ?
            context.screenHeight*AppDimens.alpha17 :
            context.screenHeight > 855 ?
            context.screenHeight*AppDimens.alpha12 :
            context.screenHeight*AppDimens.alpha14,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              scrollDirection: Axis.horizontal,
              itemBuilder:(context,index)=>EventsWidget(
                eventsData: EventsData(
                  title: 'Online Meeting',
                  desc: 'Online Meeting With Mobile Developers Team',
                  image: '',
                  date: '15 july 2025',
                  time: '10:30',
                ),
              ),
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall20,),
          InkWell(
            onTap: () {},
            child: _buildSectionTitle('أحدث الطلبات ', 'عرض الجميع'),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          SizedBox(
            height: context.screenHeight > 700 ?context.screenHeight*AppDimens.alpha08 :context.screenHeight*AppDimens.alpha12,
            child: ListView.builder(
              // shrinkWrap: true,
              itemCount: 2,
              scrollDirection: Axis.horizontal,
              itemBuilder:(context,index)=>
              const ApprovalWidget(
                hasPadding: true,
                title: 'نقل مشروع X إلي فريق الدعم',
              ),
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall20,),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.padding20,
            ),
            child: Text(context.l10n.acceptedRequests,
              style: const TextStyle(
                  fontSize: AppDimens.fontSize18,
                  fontWeight: FontWeight.bold
              ),),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          SizedBox(
            height: context.screenHeight > 855 ?context.screenHeight*AppDimens.alpha09 :context.screenHeight*AppDimens.alpha12,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              scrollDirection: Axis.horizontal,
              itemBuilder:(context,index)=>
                  AcceptedDeclinedRequestsWidget(
                    title: 'زيادة مرتب', // this value from backend
                    image: Assets.images.acceptCircle.path,),
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall20,),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.spaceSmall20,
            ),
            child: Text(context.l10n.declinedRequests,
              style: const TextStyle(
                  fontSize: AppDimens.fontSize18,
                  fontWeight: FontWeight.bold
              ),),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          SizedBox(
            height: context.screenHeight > 855 ?context.screenHeight*AppDimens.alpha09 :context.screenHeight*AppDimens.alpha12,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              scrollDirection: Axis.horizontal,
              itemBuilder:(context,index)=>
                  AcceptedDeclinedRequestsWidget(
                    title: 'رفع التأمين', // this value from backend
                    image: Assets.images.declinedCircle.path,),
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall20,),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, String action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          Text(
            action,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

}
