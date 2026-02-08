import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';

class AccountStatementReportsItemWidget extends StatelessWidget {
  const AccountStatementReportsItemWidget({
    required this.modelItem,
    super.key,
  });

  factory AccountStatementReportsItemWidget.loading() {
    return AccountStatementReportsItemWidget(
      modelItem: AccountStatementModel.mock(),
    );
  }

  final AccountStatementModel modelItem;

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
              '${context.l10n.accountStatement}${modelItem.accountName ?? '-'}',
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
            modelItem.date ?? '-',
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
          Expanded(child: _LeftColumn(context)),
          SizedBox(width: 30,),
          Expanded(child: _RightColumn(context)),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LEFT
  // ---------------------------------------------------------------------------
  Widget _LeftColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InfoRow(
          context,
          context.l10n.entryNumber,
          modelItem.entryNo,
        ),

        _InfoRow(
          context,
         context.l10n.entryType,
          modelItem.entryType ?? '-',
        ),
        _InfoRow(
          context,
          context.l10n.accountNumber,
          modelItem.accountNo,
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT
  // ---------------------------------------------------------------------------
  Widget _RightColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InfoRow(
          context,
         context.l10n.debit,
          modelItem.debit,
        ),
        _InfoRow(
          context,
         context.l10n.credit,
          modelItem.credit,
        ),
        _InfoRow(
          context,
          context.l10n.balance,
          modelItem.balance,
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // REUSABLE ROW
  // ---------------------------------------------------------------------------
  Widget _InfoRow(BuildContext context, String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            '$title :',
            style: context.bodyMedium?.copyWith(
              fontSize: 12,
              color: context.bodyMedium?.color?.withValues(alpha: .8),
            ),
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              formatNumber(value),
              overflow: TextOverflow.ellipsis,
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
