import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

class InactivityWrapper extends StatefulWidget {
  const InactivityWrapper({required this.child, super.key});

  final Widget child;

  @override
  State<InactivityWrapper> createState() => _InactivityWrapperState();
}

class _InactivityWrapperState extends State<InactivityWrapper> {
  final _inactivityService = getIt<InactivityService>();

  @override
  void initState() {
    super.initState();
    _inactivityService
      ..onInactivityTimeout = _showSessionExpiredDialog
      ..resetTimer();
  }

  void _showSessionExpiredDialog() {
    context.warningToast(message: context.l10n.english);
    _inactivityService.logout();
  }

  @override
  void dispose() {
    _inactivityService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _inactivityService.resetTimer(),
      onPointerUp: (_) => _inactivityService.resetTimer(),
      child: widget.child,
    );
  }
}
