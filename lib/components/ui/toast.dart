import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

enum ToastType { success, error, info }

/// Toast component matching React Toast
class PsyToast extends StatelessWidget {
  final ToastType type;
  final String message;
  final bool visible;
  final VoidCallback? onClose;
  final String? actionLabel;
  final VoidCallback? onAction;

  const PsyToast({
    super.key,
    required this.type,
    required this.message,
    required this.visible,
    this.onClose,
    this.actionLabel,
    this.onAction,
  });

  Color _getBackgroundColor() {
    switch (type) {
      case ToastType.success:
        return PsyColors.green600;
      case ToastType.error:
        return PsyColors.red600;
      case ToastType.info:
        return PsyColors.gray800;
    }
  }

  IconData _getIcon() {
    switch (type) {
      case ToastType.success:
        return Icons.check_circle;
      case ToastType.error:
        return Icons.cancel;
      case ToastType.info:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox.shrink();

    return Positioned(
      top: Spacing.lg,
      left: Spacing.lg,
      right: Spacing.lg,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(Spacing.md),
          decoration: BoxDecoration(
            color: _getBackgroundColor(),
            borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                _getIcon(),
                size: 20,
                color: Colors.white.withOpacity(0.9),
              ),
              const SizedBox(width: Spacing.md),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    fontSize: FontSizes.sm,
                    fontWeight: FontWeights.medium,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(width: Spacing.sm),
                TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    padding: const EdgeInsets.symmetric(
                      horizontal: Spacing.md,
                      vertical: Spacing.xs + 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(BorderRadiusValues.lg),
                    ),
                  ),
                  child: Text(
                    actionLabel!,
                    style: const TextStyle(
                      fontSize: FontSizes.xs,
                      fontWeight: FontWeights.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ] else if (onClose != null) ...[
                const SizedBox(width: Spacing.sm),
                IconButton(
                  onPressed: onClose,
                  icon: Icon(
                    Icons.close,
                    size: 12,
                    color: Colors.white.withOpacity(0.7),
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ],
          ),
        ),
      )
        .animate(target: visible ? 1 : 0)
        .slideY(
          begin: -1.5,
          end: 0,
          duration: 500.ms,
          curve: Curves.easeOutCubic,
        )
        .fade(
          begin: 0,
          end: 1,
          duration: 500.ms,
        ),
    );
  }
}

