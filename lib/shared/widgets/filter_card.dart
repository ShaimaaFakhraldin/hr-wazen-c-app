import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:flutter/material.dart';

class FilterCard extends StatelessWidget {
  const FilterCard({
    required this.isSelected,
    required this.onTap,
    required this.title,
    this.icon,
    super.key,
  });

  final bool isSelected;
  final VoidCallback onTap;
  final String title;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final hasIcon = icon != null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: isSelected ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeInOut,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(
            begin: isSelected ? 2 : 1,
            end: isSelected ? 2 : 1,
          ),
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeInOut,
          builder: (context, blurRadius, child) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                color: context.surface,
                border: Border.all(
                  color: isSelected
                      ? Theme.of(context).primaryColor
                      : Colors.grey[300]!,
                ),
                borderRadius: BorderRadius.circular(AppDimens.x3s),
                boxShadow: [
                  BoxShadow(
                    color: isSelected
                        ? Theme.of(context).primaryColor.withOpacity(0.4)
                        : context.shadow.withOpacity(0.2),
                    blurRadius: blurRadius,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppDimens.x5s),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    if (hasIcon)
                      SizedBox(
                        height: 32,
                        child: icon,
                      ),
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 150),
                      style: context.labelMedium!.copyWith(
                        color: isSelected
                            ? Theme.of(context).primaryColor
                            : context.onSurface,
                        fontSize: hasIcon ? 11 : 12,
                        fontWeight:
                            hasIcon ? FontWeight.normal : FontWeight.w500,
                      ),
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.fade,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
