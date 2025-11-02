import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';

class FAQCard extends StatefulWidget {
  const FAQCard({
    required this.dataModel,
    this.loading = false,
    super.key,
  });

  final FaqModelData dataModel;
  final bool loading;

  @override
  State<FAQCard> createState() => _FAQCardState();
}

class _FAQCardState extends State<FAQCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final loading = widget.loading;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: ShapeDecoration(
        color: context.isDarkMode ? const Color(0xff0D0D0D) : context.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        shadows: const [
          BoxShadow(
            color: Color(0x269B9B9B),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: loading ? null : () => setState(() => _open = !_open),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              child: Row(
                children: [
                  Expanded(
                    child: loading
                        ? Container(
                            height: 16,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: context.shimmerColor,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          )
                        : Text(
                            widget.dataModel.question ?? '',
                            style: context.labelMedium?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                  const Spacer(),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: loading
                          ? context.shimmerColor
                          : const Color(0xFF2FA1A1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: loading
                        ? const SizedBox()
                        : AnimatedRotation(
                            turns: _open ? 0.5 : 0,
                            duration: const Duration(milliseconds: 300),
                            child: const Icon(
                              Icons.keyboard_arrow_up,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
              decoration: ShapeDecoration(
                color: context.labelMedium?.color?.withValues(
                  alpha: .5,
                ),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                shadows: const [
                  BoxShadow(
                    color: Color(0x269B9B9B),
                    blurRadius: 5,
                    spreadRadius: 1,
                  ),
                ],
              ),

              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              child: Text(
                '. ${widget.dataModel.answer ?? ''}',
                style: const TextStyle(fontSize: 15, height: 1.4),
              ),
            ),
            crossFadeState: _open
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }
}
