import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

/// Card component matching React Card
class PsyCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool active;
  final EdgeInsets? padding;

  const PsyCard({
    super.key,
    required this.child,
    this.onTap,
    this.active = false,
    this.padding,
  });

  @override
  State<PsyCard> createState() => _PsyCardState();
}

class _PsyCardState extends State<PsyCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.onTap != null ? (_) => setState(() => _isPressed = true) : null,
      onTapUp: widget.onTap != null ? (_) {
        setState(() => _isPressed = false);
        widget.onTap!();
      } : null,
      onTapCancel: widget.onTap != null ? () => setState(() => _isPressed = false) : null,
      child: Transform.scale(
        scale: _isPressed && widget.onTap != null ? 0.98 : 1.0,
        child: Container(
          padding: widget.padding ?? const EdgeInsets.all(Spacing.lg),
          decoration: BoxDecoration(
            color: PsyColors.psySurface,
            borderRadius: BorderRadius.circular(BorderRadiusValues.card),
            border: Border.all(
              color: widget.active 
                  ? PsyColors.psyGreen.withOpacity(0.3)
                  : PsyColors.gray100,
              width: 1,
            ),
            boxShadow: widget.active ? PsyShadows.softActive : PsyShadows.soft,
          ),
          child: widget.child,
        ),
      ).animate(target: _isPressed ? 1 : 0).scale(duration: 200.ms),
    );
  }
}

