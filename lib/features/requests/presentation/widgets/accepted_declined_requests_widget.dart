import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/sheets/modal_sheet_wrapper.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';

class AcceptedDeclinedRequestsWidget extends StatelessWidget {
  const AcceptedDeclinedRequestsWidget({
    required this.title,
    required this.type,
    required this.image,
    required this.date,
    required this.isLoading,
    required this.no,
    required this.startDate,
    required this.endDate,
    required this.requestProgress,
    required this.note,
    super.key,
  });

  final String title;
  final String type;
  final String image;
  final String date;
  final String no;
  final bool isLoading;
  final String startDate;
  final String endDate;
  final String requestProgress;
  final String note;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showRequestDetails(context),
      child: Container(
        width: context.screenWidth <= 400
            ? context.screenWidth * AppDimens.a6
            : context.screenWidth * AppDimens.a55,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.x7s,
          vertical: AppDimens.x6s,
        ),
        child: MainCardWidget(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '#$no',
                      maxLines: 1,
                      style: context.labelMedium?.copyWith(
                        fontSize: AppDimens.x4s,
                        color: context.labelMedium?.color?.withValues(
                          alpha: .5,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      title,
                      maxLines: 1,
                      style: context.labelMedium?.copyWith(
                        fontSize: AppDimens.x3s,
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // const SizedBox(
                    //   height: 5,
                    // ),
                    Text(
                      type,
                      maxLines: 1,
                      style: context.labelMedium?.copyWith(
                        fontSize: AppDimens.x4s,
                        color: context.labelMedium?.color?.withValues(
                          alpha: .5,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // const SizedBox(
                    //   height: 5,
                    // ),
                    Text(
                      date,
                      maxLines: 1,
                      style: context.labelMedium?.copyWith(
                        fontSize: AppDimens.x4s,
                        color: context.labelMedium?.color?.withValues(
                          alpha: .5,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SvgPicture.asset(
                image,
                height: 26,
                width: 26,
                colorFilter: isLoading
                    ? ColorFilter.mode(
                        context.shimmerColor,
                        BlendMode.srcIn,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _showRequestDetails(BuildContext context) {
    context.openBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: ModalSheetWrapper(
        title: '',
        hasCloseButton: false,
        child: RequestDetails(
          title: title,
          type: type,
          image: image,
          date: date,
          requestProgress: requestProgress,
          note: note,
          isLoading: isLoading,
          no: no,
        ),
      ),
    );
  }
}
class RequestDetails extends StatelessWidget {
  const RequestDetails({
    required this.title,
    required this.type,
    required this.image,
    required this.date,
    required this.requestProgress,
    required this.note,
    required this.isLoading,
    required this.no,
    super.key,
  });

  final String title;
  final String type;
  final String image;
  final String date;
  final String no;
  final String requestProgress;
  final String note;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return SafeArea(
      child: PageContainer(
        verticalPadding: 0,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // const SizedBox(height: AppDimens.x6s),
            Text(
              'تفاصيل الطلب',
              textAlign: TextAlign.center,
            style: context.labelMedium?.copyWith(
              fontSize: AppDimens.x2s,
              overflow: TextOverflow.ellipsis,
              fontWeight: FontWeight.bold,
            )
            ),
            const SizedBox(height: AppDimens.x3s),
            // Row(
            //
            //   children: [
            //     Text(
            //       context.l10n.requestType,
            //       style:
            //           TextStyle(
            //             fontSize: 12,
            //             fontWeight: FontWeight.w400,
            //             color: colorScheme.onSurfaceVariant,
            //           ),
            //     ),
            //     const SizedBox(width: 4),
            //         Icon(
            //           Icons.info_outline,
            //           color:  colorScheme.onSurfaceVariant,
            //           size: 16,
            //         ),
            //
            //
            //   ],
            // ),
            MainCardWidget(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '#$no',
                          maxLines: 1,
                          style: context.labelMedium?.copyWith(
                            fontSize: AppDimens.x4s,
                            color: context.labelMedium?.color?.withValues(
                              alpha: .5,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          title,
                          maxLines: 1,
                          style: context.labelMedium?.copyWith(
                            fontSize: AppDimens.x3s,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // const SizedBox(
                        //   height: 5,
                        // ),
                        Text(
                          type,
                          maxLines: 1,
                          style: context.labelMedium?.copyWith(
                            fontSize: AppDimens.x4s,
                            color: context.labelMedium?.color?.withValues(
                              alpha: .5,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        // const SizedBox(
                        //   height: 5,
                        // ),
                        Text(
                          date,
                          maxLines: 1,
                          style: context.labelMedium?.copyWith(
                            fontSize: AppDimens.x4s,
                            color: context.labelMedium?.color?.withValues(
                              alpha: .5,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          note,
                          maxLines: 1,
                          style: context.labelMedium?.copyWith(
                            fontSize: AppDimens.x4s,
                            color: context.labelMedium?.color?.withValues(
                              alpha: .5,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  SvgPicture.asset(
                    image,
                    height: 26,
                    width: 26,
                    colorFilter: isLoading
                        ? ColorFilter.mode(
                      context.shimmerColor,
                      BlendMode.srcIn,
                    )
                        : null,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.x4s),

          ],
        ),
      ),
    );
  }

}
