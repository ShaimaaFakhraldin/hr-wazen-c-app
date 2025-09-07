import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/core.dart';

enum ActionsTypes {
  salarySlip(id: 1),
  timeSheet(id: 2);

  const ActionsTypes({required this.id});

  final int id;

  String actionName(BuildContext context) {
    switch (this) {
      case ActionsTypes.salarySlip:
        return context.l10n.english;
      case ActionsTypes.timeSheet:
        return context.l10n.english;
    }
  }

  void actionRoute(BuildContext context) {
    switch (this) {
      case ActionsTypes.salarySlip:
        context.router.pushNamed("name");
      case ActionsTypes.timeSheet:
        context.router.pushNamed("name");
    }
  }
}
