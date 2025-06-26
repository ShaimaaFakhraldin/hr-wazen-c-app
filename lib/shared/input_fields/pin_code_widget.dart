import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';

class PinCodeWidget extends StatefulWidget {
  /// A customizable widget for entering PIN or OTP codes.
  const PinCodeWidget({
    required this.onChanged,
    this.onCompleted,
    this.count = 4,
    this.obscureText = true,
    super.key,
  });

  /// Callback triggered when the PIN is completed.
  final ValueChanged<String>? onCompleted;

  /// Callback triggered when the PIN value changes.
  final ValueChanged<String>? onChanged;

  /// The number of digits in the PIN.
  final int count;
  final bool obscureText;

  /// Optional width for the PIN input widget.

  @override
  State<PinCodeWidget> createState() => _PinCodeWidgetState();
}

class _PinCodeWidgetState extends State<PinCodeWidget> {
  late final SmsRetriever smsRetriever;
  late final TextEditingController pinController;
  late final FocusNode focusNode;

  final SmartAuth smartAuth = SmartAuth.instance;

  @override
  void initState() {
    super.initState();
    pinController = TextEditingController();
    focusNode = FocusNode();

    // Initialize SMS Retriever for autofill support.
    smsRetriever = SmsRetrieverService(smartAuth);
  }

  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  /// Creates a reusable `PinTheme` for various PIN states.
  PinTheme _buildPinTheme({
    required double width,
    required double height,
    required Color borderColor,
    Color? backgroundColor,
  }) {
    return PinTheme(
      width: width,
      height: height,
      textStyle: const TextStyle(
        fontSize: 22,
        color: Color.fromRGBO(30, 60, 87, 1),
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1.2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      horizontal: widget.count > 4 ? 16 : 24,
    );

    final defaultPinTheme = _buildPinTheme(
      width: 56,
      height: 56,
      borderColor: const Color(0xFFCCD4DF),
    );

    return Padding(
      padding: padding,
      child: SizedBox(
        height: 100,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Pinput(
            length: widget.count,
            controller: pinController,
            focusNode: focusNode,
            smsRetriever: smsRetriever,
            defaultPinTheme: defaultPinTheme,
            separatorBuilder: (_) => const SizedBox(width: 8),

            // PIN Validation logic.
            validator: (String? pin) {
              if (pin == null || pin.isEmpty) {
                return context.l10n.english;
              }
              if (!pin.isNumeric()) {
                return context.l10n.english;
              }
              if (pin.length < widget.count) {
                return '${context.l10n.english}'
                    ' ${widget.count} ${context.l10n.english}';
              }
              return null;
            },

            // Trigger callbacks for input completion and changes.
            onCompleted: widget.onCompleted,
            onChanged: widget.onChanged,

            // Error message display.
            errorBuilder: (String? error, _) => Container(
              margin: const EdgeInsets.only(top: 20),
              alignment: Alignment.center,
              child: Text(
                error ?? '',
                style: context.labelMedium?.copyWith(
                  color: Colors.red,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),

            // Haptic feedback for better UX.
            hapticFeedbackType: HapticFeedbackType.lightImpact,

            // Custom cursor design for the input.
            cursor: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 9),
                  width: 22,
                  height: 1,
                  color: Colors.black,
                ),
              ],
            ),

            // Styling for specific input states.
            focusedPinTheme: _buildPinTheme(
              width: 60,
              height: 60,
              borderColor: ThemeColors.secondary,
            ),
            submittedPinTheme: _buildPinTheme(
              width: 56,
              height: 56,
              borderColor: const Color(0xFFCCD4DF),
              backgroundColor: Colors.transparent,
            ),
            errorPinTheme: _buildPinTheme(
              width: 56,
              height: 56,
              borderColor: Colors.redAccent,
            ),
            obscureText: widget.obscureText,
            obscuringCharacter: '*',
          ),
        ),
      ),
    );
  }
}
