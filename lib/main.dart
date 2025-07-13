import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/features/home/data/models/events_data.dart';
import 'package:hr_wazen/features/home/presentation/widgets/events_widget.dart';
import 'package:hr_wazen/features/home/presentation/widgets/start_work_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/accepted_declined_requests_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/approval_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/app_text.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        name: 'Elasaby', //the name should get from Shared Preferences
        job: 'Mobile Developer', //the job should get from Shared Preferences
        // the image should get from Shared Preferences
        image: Assets.images.avatar.path,
      ),
      body: Container(
        height: AppDimens.screenHeight(context),
        width: AppDimens.screenWidth(context),
        color: AppColors.supportiveLight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: AppDimens.screenWidth(context),
              height: AppDimens.screenHeight(context)*AppDimens.alpha1,
              decoration: const BoxDecoration(
                color: AppColors.primary,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  StartWorkWidget(
                    title: 'Start Work',
                    image: Assets.images.signInCircle.path,
                  ),
                  StartWorkWidget(
                    title: 'Permission',
                    image: Assets.images.flagAlt.path,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.padding10,),
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimens.padding20,
              ),
              child: Text('Upcoming Events',
                style: TextStyle(
                    fontSize: AppDimens.fontSize18,
                    fontWeight: FontWeight.bold
                ),),
            ),
            const SizedBox(height: AppDimens.padding10,),
            EventsWidget(eventsData: EventsData(
              title: 'Online Meeting',
              desc: 'Online Meeting with Mobile Team Developers',
              image: Assets.images.screen.path,
              date: '10 july 2025',
              time: '10:30',
            )),
            const SizedBox(height: AppDimens.padding10,),
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimens.padding20,
              ),
              child: Text('Approval Requests',
                style: TextStyle(
                    fontSize: AppDimens.fontSize18,
                    fontWeight: FontWeight.bold
                ),),
            ),
            const SizedBox(height: AppDimens.padding10,),
            const ApprovalWidget(title: 'نقل مشروع X إلي فريق الدعم',),
            const SizedBox(height: AppDimens.padding20,),
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimens.padding20,
              ),
              child: Text('Accepted Requests',
                style: TextStyle(
                    fontSize: AppDimens.fontSize18,
                    fontWeight: FontWeight.bold
                ),),
            ),
            const SizedBox(height: AppDimens.padding10,),
             AcceptedDeclinedRequestsWidget(
              title: 'زيادة مرتب',
              image: Assets.images.acceptCircle.path,),
            const SizedBox(height: AppDimens.padding20,),
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimens.padding20,
              ),
              child: Text('Declined Requests',
                style: TextStyle(
                    fontSize: AppDimens.fontSize18,
                    fontWeight: FontWeight.bold
                ),),
            ),
            const SizedBox(height: AppDimens.padding10,),
            AcceptedDeclinedRequestsWidget(
              title: 'زيادة مرتب',
              image: Assets.images.declinedCircle.path,),
          ],
        ),
      ),
    );
  }
}
