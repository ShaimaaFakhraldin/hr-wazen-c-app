import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';

class HomeMainView extends StatelessWidget {
  const HomeMainView({super.key});

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              context.read<BottomNavCubit>().changePage(page: 1);
            },
            child:  _buildSectionTitle(
              'الفعاليات القادمة',
              'عرض الجميع',
            ),
          ),
          const SizedBox(
            height: AppDimens.spaceSmall10,
          ),
          TaskItem(
            task: SampleData.getTasksForDate(DateTime.now())[0],
          ),
          const SizedBox(
            height: AppDimens.spaceSmall20,
          ),
          InkWell(
            onTap: () {
              context.router.pushNamed(RoutePaths.newEvents);
            },
            child: _buildSectionTitle(
              'الفعاليات القادمة',
              'عرض الجميع',
            ),
          ),
          const SizedBox(
            height: AppDimens.spaceSmall10,
          ),
          SizedBox(
            height: context.screenHeight < 700
                ? context.screenHeight * AppDimens.alpha17
                : context.screenHeight > 855
                ? context.screenHeight * AppDimens.alpha12
                : context.screenHeight * AppDimens.alpha14,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => EventsWidget(
                eventsData: EventsData(
                  title: 'Online Meeting',
                  desc:
                      'Online Meeting With Mobile Developers Team to discuss'
                      ' the new project MyWazen',
                  image: '',
                  date: '15 july 2025',
                  time: '10:30',
                ),
              ),
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall20,),
          InkWell(
            onTap: () {
              context.read<BottomNavCubit>().changePage(page: 3);
            },
            child: _buildSectionTitle('أحدث الطلبات ', 'عرض الجميع'),
          ),

          const SizedBox(
            height: AppDimens.spaceSmall20,
          ),
          Text(
            context.l10n.acceptedRequests,
            style: const TextStyle(
              fontSize: AppDimens.fontSize14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: AppDimens.spaceSmall10,
          ),
          SizedBox(
            height: context.screenHeight > 855
                ? context.screenHeight * AppDimens.alpha09
                : context.screenHeight * AppDimens.alpha12,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              scrollDirection: Axis.horizontal,
              itemBuilder:(context,index)=>
                  AcceptedDeclinedRequestsWidget(
                    title: 'زيادة مرتب', // this value from backend
                    date: '5/9/2025',
                    no: '125',
                    image: Assets.images.acceptCircle.path,),
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall20,),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.spaceSmall10,
            ),
            child: Text(context.l10n.pendingRequests,
              style: const TextStyle(
                  fontSize: AppDimens.fontSize14,
                  fontWeight: FontWeight.bold
              ),),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          SizedBox(
            height:
            // context.screenHeight > 855 ?
            // context.screenHeight*AppDimens.alpha09 :
            context.screenHeight*AppDimens.alpha12,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              scrollDirection: Axis.horizontal,
              itemBuilder:(context,index)=>
                  AcceptedDeclinedRequestsWidget(
                    title: 'طلب اجازة', // this value from backend
                    date: '5/9/2025',
                    no: '124',
                    image: Assets.images.clock.path,),
            ),
          ),
          const SizedBox(height: AppDimens.spaceSmall20,),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.spaceSmall10,
            ),
            child: Text(context.l10n.declinedRequests,
              style: const TextStyle(
                  fontSize: AppDimens.fontSize14,
                  fontWeight: FontWeight.bold
              ),),
          ),
          const SizedBox(height: AppDimens.spaceSmall10,),
          SizedBox(
            height:
            // context.screenHeight > 855 ?
            // context.screenHeight*AppDimens.alpha09 :
            context.screenHeight*AppDimens.alpha12,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              scrollDirection: Axis.horizontal,
              itemBuilder:(context,index)=>
                  AcceptedDeclinedRequestsWidget(
                    title: 'رفع التأمين', // this value from backend
                    date: '5/9/2025',
                    no: '124',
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
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold,),
          ),
          Text(
            action,
            style: const TextStyle(
              color: AppColors.lightPrimary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

}
