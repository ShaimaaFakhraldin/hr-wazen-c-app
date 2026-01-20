class OwnerReportsEndpoints {
  OwnerReportsEndpoints._();

  // -------------------------
  // Account Balances
  // -------------------------
  static const _accountBalancesBase = 'owner-accountbalances';

  static const String accountBalancesList =
      '$_accountBalancesBase/accountbalances';

  static const String accountBalancesFilter =
      '$_accountBalancesBase/get-accounts';

  // -------------------------
  // Account Statement
  // -------------------------
  static const _accountStatementBase = 'owner-account-statement';

  static const String accountStatementList =
      '$_accountStatementBase/account-statement';

  static const String accountStatementFilter =
      '$_accountStatementBase/get-accounts';

  // -------------------------
  // Sales
  // -------------------------
  static const _salesBase = 'owner-sales';

  static const String salesList = '$_salesBase/sales';

  static const String salesFilter = '$_salesBase/get-accounts';



// -------------------------
// credits
// -------------------------
  static const _creditsBase = 'owner-approval-cycle';
  static const String creditsStatitstics = '$_creditsBase/get-statistics';
  static const String getDocuments = '$_creditsBase/get-documents';

  // reports home
  static const String ownerReports='owner-reports';

  static const String firstRecord = '$ownerReports/get-first-records';

  static const String financialTable = '$ownerReports/financial-table';

  static const String changeDocumentStatus = '$_creditsBase/approve-document';

}
