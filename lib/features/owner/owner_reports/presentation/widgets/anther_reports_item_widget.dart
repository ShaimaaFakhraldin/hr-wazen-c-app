import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';

class SalesReportsItemWidget extends StatelessWidget {
  const SalesReportsItemWidget({
    required this.salesModelItem,
    super.key,
  });

  final SalesModel salesModelItem;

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
              '${salesModelItem.DocNo ?? '-'}#',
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
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
          ),
          child: Text(
            salesModelItem.paymentMethod ?? '-',
            style: context.labelMedium?.copyWith(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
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
          Expanded(child: _RightColumn(context)),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LEFT COLUMN
  // ---------------------------------------------------------------------------
  Widget _LeftColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InfoRow(
          context,
          'تاريخ الفاتورة',
          salesModelItem.DocDt,
        ),
        _InfoRow(
          context,
          'اسم العميل',
          salesModelItem.customerName,
        ),
        _InfoRow(
          context,
          'اسم المندوب',
          salesModelItem.salesmanName,
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT COLUMN
  // ---------------------------------------------------------------------------
  Widget _RightColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InfoRow(
          context,
          'قيمة البيع',
          formatNumber(salesModelItem.totalSales),
        ),
        _InfoRow(
          context,
          'قيمة الخصم',
          formatNumber(salesModelItem.totalDiscount),
        ),
        _InfoRow(
          context,
          'الصافي',
          formatNumber(salesModelItem.net),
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
              value?.toString() ?? '-',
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
class AccountStatementReportsItemWidget extends StatelessWidget {
  const AccountStatementReportsItemWidget({
    required this.modelItem,
    super.key,
  });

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
              'كشف حساب ${modelItem.accountName ?? '-'}',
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
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
          ),
          child: Text(
            modelItem.description ?? '-',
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
          'رقم القيد',
          modelItem.entryNo,
        ),

        _InfoRow(
          context,
          'نوع القيد',
          modelItem.entryType ?? '-',
        ),
        _InfoRow(
          context,
          'رقم الحساب',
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
          'مدين',
          modelItem.debit,
        ),
        _InfoRow(
          context,
          'دائن',
          modelItem.credit,
        ),
        _InfoRow(
          context,
          'الرصيد',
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
class AccountBalanceReportsItemWidget extends StatelessWidget {
  const AccountBalanceReportsItemWidget({
    required this.model,
    super.key,
  });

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
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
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
          'رصيد أول المدة مدين',
          model.debitBeginning,
        ),
        _InfoRow(
          context,
          'الحركة مدين',
          model.debitTotal,
        ),
        _InfoRow(
          context,
          'رصيد آخر المدة مدين',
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
          'رصيد أول المدة دائن',
          model.creditBeginning,
        ),
        _InfoRow(
          context,
          'الحركة دائن',
          model.creditTotal,
        ),
        _InfoRow(
          context,
          'رصيد آخر المدة دائن',
          model.creditEnding,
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
