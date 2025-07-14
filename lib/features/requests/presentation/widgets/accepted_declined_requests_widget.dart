import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';

class AcceptedDeclinedRequestsWidget extends StatelessWidget {
  const AcceptedDeclinedRequestsWidget({
    required this.title,
    required this.image,
    super.key});
  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.padding20,
      ),
      child: Material(
        elevation: 3,
        borderRadius: AppBorders.borderRadiusLg,
        child: Container(
          width: AppDimens.screenWidth(context) <=1000?
          AppDimens.screenWidth(context)*AppDimens.alpha6
              :AppDimens.screenWidth(context)*AppDimens.alpha55,
          padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.x3s,
              vertical: AppDimens.x6s),
          decoration: const BoxDecoration(
            color: AppColors.supportiveLight,
            borderRadius: AppBorders.borderRadiusLg,
          ),
          child: Row(
            children: [
              SizedBox(
                width: AppDimens.screenWidth(context)*AppDimens.alpha35,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Request Type',
                      maxLines: 1,
                      style: TextStyle(
                          fontSize: AppDimens.fontSize18,
                          overflow: TextOverflow.ellipsis
                      ),),
                    Text(title,
                      maxLines: 1,
                      style: const TextStyle(
                          fontSize: AppDimens.fontSize18,
                          overflow: TextOverflow.ellipsis
                      ),),
                  ],
                ),
              ),
              const Spacer(),
              SvgPicture.asset(
                image,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
