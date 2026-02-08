import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';



class AccountBalanceReportsItemWidget extends StatelessWidget {
  const AccountBalanceReportsItemWidget({
    required this.model,
    super.key,
  });

  factory AccountBalanceReportsItemWidget.loading() {
    return AccountBalanceReportsItemWidget(
      model: AccountBalanceModel.mock(),
    );
  }

  final AccountBalanceModel model;
  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _Header(context),
          _Body(context),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // HEADER
  // ---------------------------------------------------------------------------
  Widget _Header(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              model.accName ?? '-',
              style: context.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          decoration: ShapeDecoration(
            color: context.primary,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadiusDirectional.only(
                topEnd: Radius.circular(16),
                bottomStart: Radius.circular(16),
              ),
            ),
          ),
          child: Text(
            '${model.accountNo}#',
            style: context.labelMedium?.copyWith(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // BODY
  // ---------------------------------------------------------------------------
  Widget _Body(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _DebitColumn(context)),
          Expanded(child: _CreditColumn(context)),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // DEBIT
  // ---------------------------------------------------------------------------
  Widget _DebitColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InfoRow(
          context,
        context.l10n.debitBeginningBalance,
          model.debitBeginning,
        ),
        _InfoRow(
          context,
          context.l10n.debitMovement,
          model.debitTotal,
        ),
        _InfoRow(
          context,
         context.l10n.debitEndingBalance,
          model.debitEnding,
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // CREDIT
  // ---------------------------------------------------------------------------
  Widget _CreditColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InfoRow(
          context,
          context.l10n.creditBeginningBalance,
          model.creditBeginning,
        ),
        _InfoRow(
          context,
         context.l10n.creditMovement,
          model.creditTotal,
        ),
        _InfoRow(
          context,
         context.l10n.creditEndingBalance,
          model.creditEnding,
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // REUSABLE ROW
  // ---------------------------------------------------------------------------
  // Widget _InfoRow(BuildContext context, String title, dynamic value) {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 4),
  //     child: Row(
  //       children: [
  //         Text(
  //           '$title :',
  //           style: context.bodyMedium?.copyWith(
  //             fontSize: 12,
  //             color: context.bodyMedium?.color?.withValues(alpha: .8),
  //           ),
  //         ),
  //         const SizedBox(width: 4),
  //         Flexible(
  //           child: Text(
  //             formatNumber(value),
  //             overflow: TextOverflow.ellipsis,
  //             style: context.bodyMedium?.copyWith(
  //               fontSize: 12,
  //               fontWeight: FontWeight.w500,
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget _InfoRow(BuildContext context, String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2, // 👈 العنوان
            child: Text(
              '$title :',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.bodyMedium?.copyWith(
                fontSize: 12,
                color: context.bodyMedium?.color?.withValues(alpha: .8),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            flex: 1, // 👈 القيمة
            child: Text(
              formatNumber(value),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.start,
              style: context.bodyMedium?.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

}
