import 'package:flutter/material.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/accepted_declined_requests_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class DeclinedRequestsWidget extends StatelessWidget {
  const DeclinedRequestsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ListView.builder(
              shrinkWrap: true,
              itemCount: 15,
              itemBuilder:(context,index)=>
                  AcceptedDeclinedRequestsWidget(
                    title: 'رفع التأمين',
                    // this value from backend
                    image: Assets.images.declinedCircle.path,),
          ),
        ),
        // const SizedBox(height: AppDimens.spaceSmall20,),
      ],
    );
  }
}
