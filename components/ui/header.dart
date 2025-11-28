import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

/// Header component matching React Header
class PsyHeader extends StatelessWidget {
  final String? title;
  final Widget? leftIcon;
  final Widget? rightIcon;
  final VoidCallback? onLeftClick;
  final VoidCallback? onRightClick;
  final String? subtitle;

  const PsyHeader({
    super.key,
    this.title,
    this.leftIcon,
    this.rightIcon,
    this.onLeftClick,
    this.onRightClick,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: Spacing.sm),
      margin: const EdgeInsets.only(bottom: Spacing.lg),
      constraints: const BoxConstraints(minHeight: 44),
      child: Row(
        children: [
          // Left Icon
          SizedBox(
            width: 40,
            child: leftIcon != null
                ? GestureDetector(
                    onTap: onLeftClick,
                    child: Opacity(
                      opacity: 0.7,
                      child: leftIcon,
                    ),
                  )
                : const SizedBox(),
          ),

          // Center Title
          Expanded(
            child: Column(
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: const TextStyle(
                      fontSize: FontSizes.xl,
                      fontWeight: FontWeights.bold,
                      color: PsyColors.psyText,
                      letterSpacing: -0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      subtitle!,
                      style: const TextStyle(
                        fontSize: FontSizes.xs,
                        fontWeight: FontWeights.medium,
                        color: PsyColors.psyGray,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),

          // Right Icon
          SizedBox(
            width: 40,
            child: rightIcon != null
                ? GestureDetector(
                    onTap: onRightClick,
                    child: Opacity(
                      opacity: 0.7,
                      child: rightIcon,
                    ),
                  )
                : const SizedBox(),
          ),
        ],
      ),
    );
  }
}

