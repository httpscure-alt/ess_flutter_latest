import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';
import '../../models/types.dart';

/// Badge component matching React Badge
class PsyBadge extends StatelessWidget {
  final BadgeStatus status;
  final Color? backgroundColor;
  final Color? textColor;

  const PsyBadge({
    super.key,
    required this.status,
    this.backgroundColor,
    this.textColor,
  });

  Color _getBackgroundColor() {
    if (backgroundColor != null) return backgroundColor!;
    switch (status) {
      case BadgeStatus.pending:
        return PsyColors.orange100;
      case BadgeStatus.approved:
      case BadgeStatus.verified:
      case BadgeStatus.active:
        return PsyColors.green100;
      case BadgeStatus.paid:
        return PsyColors.blue100;
      case BadgeStatus.rejected:
        return PsyColors.red100;
      case BadgeStatus.inactive:
        return PsyColors.gray100;
      case BadgeStatus.missing:
        return PsyColors.red50;
    }
  }

  Color _getTextColor() {
    if (textColor != null) return textColor!;
    switch (status) {
      case BadgeStatus.pending:
        return PsyColors.orange700;
      case BadgeStatus.approved:
      case BadgeStatus.verified:
      case BadgeStatus.active:
        return PsyColors.green700;
      case BadgeStatus.paid:
        return PsyColors.blue600;
      case BadgeStatus.rejected:
        return PsyColors.red700;
      case BadgeStatus.inactive:
        return PsyColors.gray600;
      case BadgeStatus.missing:
        return PsyColors.red600;
    }
  }

  String _getLabel() {
    return status.name.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: Spacing.xs,
      ),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(BorderRadiusValues.lg),
        border: status == BadgeStatus.missing
            ? Border.all(color: PsyColors.red100, width: 1)
            : null,
      ),
      child: Text(
        _getLabel(),
        style: TextStyle(
          fontSize: FontSizes.xs,
          fontWeight: FontWeights.bold,
          color: _getTextColor(),
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

