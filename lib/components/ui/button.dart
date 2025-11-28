import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

enum ButtonVariant {
  primary,
  secondary,
  outline,
  ghost,
  danger,
  dangerLight,
}

/// Button component matching React Button
class PsyButton extends StatefulWidget {
  final Widget? child;
  final String? text;
  final ButtonVariant variant;
  final bool isLoading;
  final Widget? icon;
  final VoidCallback? onPressed;
  final bool enabled;
  final double? height;
  final double? width;

  const PsyButton({
    super.key,
    this.child,
    this.text,
    this.variant = ButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.onPressed,
    this.enabled = true,
    this.height,
    this.width,
  });

  @override
  State<PsyButton> createState() => _PsyButtonState();
}

class _PsyButtonState extends State<PsyButton> {
  bool _isPressed = false;

  Color _getBackgroundColor() {
    if (!widget.enabled || widget.isLoading) {
      return PsyColors.gray300;
    }
    switch (widget.variant) {
      case ButtonVariant.primary:
        return PsyColors.psyGreen;
      case ButtonVariant.secondary:
        return PsyColors.white;
      case ButtonVariant.outline:
        return Colors.transparent;
      case ButtonVariant.ghost:
        return Colors.transparent;
      case ButtonVariant.danger:
        return PsyColors.red600;
      case ButtonVariant.dangerLight:
        return PsyColors.red50;
    }
  }

  Color _getTextColor() {
    if (!widget.enabled || widget.isLoading) {
      return PsyColors.gray500;
    }
    switch (widget.variant) {
      case ButtonVariant.primary:
        return PsyColors.white;
      case ButtonVariant.secondary:
        return PsyColors.psyText;
      case ButtonVariant.outline:
        return PsyColors.psyGreen;
      case ButtonVariant.ghost:
        return PsyColors.psyGray;
      case ButtonVariant.danger:
        return PsyColors.white;
      case ButtonVariant.dangerLight:
        return PsyColors.red600;
    }
  }

  Color _getBorderColor() {
    switch (widget.variant) {
      case ButtonVariant.primary:
      case ButtonVariant.secondary:
        return PsyColors.gray200;
      case ButtonVariant.outline:
        return PsyColors.psyGreen;
      case ButtonVariant.ghost:
        return Colors.transparent;
      case ButtonVariant.danger:
        return Colors.transparent;
      case ButtonVariant.dangerLight:
        return PsyColors.red100;
    }
  }

  List<BoxShadow>? _getShadow() {
    switch (widget.variant) {
      case ButtonVariant.primary:
        return PsyShadows.psyGreenShadow;
      case ButtonVariant.secondary:
        return PsyShadows.soft;
      case ButtonVariant.danger:
        return [
          BoxShadow(
            color: PsyColors.red600.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ];
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = widget.child ??
        (widget.text != null
            ? Text(
                widget.text!,
                style: TextStyle(
                  fontSize: FontSizes.sm,
                  fontWeight: FontWeights.bold,
                  letterSpacing: 0.5,
                  color: _getTextColor(),
                ),
              )
            : const SizedBox.shrink());

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        if (widget.enabled && !widget.isLoading && widget.onPressed != null) {
          widget.onPressed!();
        }
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: Transform.scale(
        scale: _isPressed && widget.enabled ? 0.95 : 1.0,
        child: Container(
          height: widget.height ?? 52,
          width: widget.width,
          decoration: BoxDecoration(
            color: _getBackgroundColor(),
            borderRadius: BorderRadius.circular(BorderRadiusValues.button),
            border: Border.all(
              color: _getBorderColor(),
              width: widget.variant == ButtonVariant.outline ? 2 : 1,
            ),
            boxShadow: _getShadow(),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.enabled && !widget.isLoading ? widget.onPressed : null,
              borderRadius: BorderRadius.circular(BorderRadiusValues.button),
              child: Opacity(
                opacity: (!widget.enabled || widget.isLoading) ? 0.5 : 1.0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.isLoading)
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(_getTextColor()),
                          ),
                        )
                      else if (widget.icon != null) ...[
                        widget.icon!,
                        const SizedBox(width: Spacing.sm),
                      ],
                      content,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

