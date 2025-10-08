import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/presentation/cubits/requests_cubit.dart';

class CreateRequest extends StatelessWidget {
  const CreateRequest({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final result = await context.router.pushPath(RoutePaths.vacationLoan);
        if (result == true && context.mounted) {
          context.read<RequestsCubit>().loadAllRequestsData();}
      },
      child: Center(
          child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10,vertical: 10),
              margin: const EdgeInsets.symmetric(
                  horizontal: 20,vertical: 20),
              decoration: BoxDecoration(
                borderRadius: AppBorders.borderRadiusSm10,
                border: Border.all(
                  color: AppColors.notificationBorder.withValues(
                    alpha: AppDimens.a35,
                  ),
                ),
              ),
              width: context.screenWidth,
              child:  Text(context.l10n.createRequest,
                  style: const TextStyle(color: AppColors.white,fontSize: 18),
                  textAlign: TextAlign.center
              )
          )
      ),
    );
  }
}
