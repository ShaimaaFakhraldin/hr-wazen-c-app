import 'package:flutter/widgets.dart';
import 'package:hr_wazen/core/core.dart';

enum EnumReportsScreens {
  balances,
  statement,
  sales,
}

extension EnumReportsScreensX on EnumReportsScreens {
  String title(BuildContext context) => switch (this) {
    EnumReportsScreens.balances => context.l10n.accountBalancesTitle,
    EnumReportsScreens.statement => context.l10n.accountStatementReportsTitle,
    EnumReportsScreens.sales => context.l10n.salesReportsTitle,
  };
}
