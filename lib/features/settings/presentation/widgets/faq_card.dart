import 'package:flutter/material.dart';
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
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 6),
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
              color: const Color(0xFFF5F8F8),
              child: Row(
                children: [
                  Expanded(
                    child: loading
                        ? Container(
                      height: 16,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    )
                        : Text(
                      widget.dataModel.question ?? '',
                      style: const TextStyle(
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
                          ? Colors.grey.shade300 // shimmer gray while loading
                          : const Color(0xFF2FA1A1), // normal teal color
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: loading
                        ? const SizedBox() // empty box during shimmer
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
              color: const Color(0xFFF5F8F8),
              padding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              child: Text(
                '. ${widget.dataModel.answer ?? ''}',
                style: const TextStyle(fontSize: 15, height: 1.4),
              ),
            ),
            crossFadeState:
            _open ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }
}
