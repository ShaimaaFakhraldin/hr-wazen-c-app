import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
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
      appBar: customAppbar(
        context: context,
        name: 'Elasaby', //the name should get from Shared Preferences
        job: 'Mobile Developer', //the job should get from Shared Preferences
        // the image should get from Shared Preferences
        image: Assets.images.avatar.path,
      ),
      body: Container(
        height: AppDimens.screenHeight(context),
        width: AppDimens.screenWidth(context),
        color: AppColors.supportiveLight,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.padding20,
          vertical: AppDimens.padding10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AppText(
              title: 'Approval Requests',
              fontSize: AppDimens.fontSize18,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: AppDimens.padding10,),
            const ApprovalWidget(title: 'نقل مشروع X إلي فريق الدعم',),
            const SizedBox(height: AppDimens.padding20,),
            AppText(
              title: 'Accepted Requests',
              fontSize: AppDimens.fontSize18,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: AppDimens.padding10,),
             AcceptedDeclinedRequestsWidget(
              title: 'زيادة مرتب',
              image: Assets.images.acceptCircle.path,),
            const SizedBox(height: AppDimens.padding20,),
            AppText(
              title: 'Declined Requests',
              fontSize: AppDimens.fontSize18,
              fontWeight: FontWeight.bold,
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
