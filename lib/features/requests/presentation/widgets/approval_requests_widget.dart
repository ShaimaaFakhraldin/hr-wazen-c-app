import 'package:flutter/material.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/approval_widget.dart';

class ApprovalRequestsWidget extends StatelessWidget {
  const ApprovalRequestsWidget({super.key});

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
            const ApprovalWidget(
              hasPadding: false,
              title: 'نقل مشروع X إلي فريق الدعم',
            ),
          ),
        ),
        // const SizedBox(height: AppDimens.spaceSmall20,),
      ],
    );
  }
}
