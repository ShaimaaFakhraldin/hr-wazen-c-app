import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/core/core.dart';

class DocumentCard extends StatelessWidget {
  const  DocumentCard({
    required this.documentNumber,
    required this.documentType,
    required this.createdBy,
    required this.status,
    required this.statusColor,
     this.onMorePressed,
    super.key,
    this.iconAssetPath,
  });

  final String documentNumber;
  final String documentType;
  final String createdBy;
  final String status;
  final Color statusColor;
  final VoidCallback? onMorePressed;
  final String? iconAssetPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.adaptiveBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xff9B9B9B).withValues(alpha: 0.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 20,
                  ),
                  child: Text(
                    documentNumber,
                    style: context.labelMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Container(
                width: 93,
                height: 30,
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(13),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: Center(
                  child: Text(
                    status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Details row
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${context.l10n.docType} $documentType',
                        style: context.labelMedium?.copyWith(
                          fontSize: 16,
                         // color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${context.l10n.createdBy}$createdBy',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                // Inside DocumentCard's build method
                if (onMorePressed != null) GestureDetector(
                  onTap: onMorePressed,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: context.adaptiveBackground,
                      border: Border.all(color: context.shimmerBase),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: iconAssetPath != null
                          ? SvgPicture.asset(iconAssetPath!)
                          : const Icon(Icons.more_vert, color: Colors.grey),
                    ),
                  ),
                ) else const SizedBox.shrink(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
