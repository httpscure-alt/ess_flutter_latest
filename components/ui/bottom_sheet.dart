import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math' as math;
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

/// BottomSheet component matching React BottomSheet
class PsyBottomSheet extends StatelessWidget {
  final bool isOpen;
  final VoidCallback onClose;
  final String title;
  final Widget child;
  final double? height;

  const PsyBottomSheet({
    super.key,
    required this.isOpen,
    required this.onClose,
    required this.title,
    required this.child,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    if (!isOpen) return const SizedBox.shrink();

    final screenHeight = MediaQuery.of(context).size.height;
    final sheetHeight = height ?? (screenHeight * 0.9);

    return Stack(
      children: [
        // Backdrop
        Positioned.fill(
          child: GestureDetector(
            onTap: onClose,
            child: Container(
              color: Colors.black.withOpacity(0.4),
            ),
          ),
        )
          .animate(target: isOpen ? 1 : 0)
          .fade(duration: 300.ms),

        // Sheet Content
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            constraints: BoxConstraints(
              maxHeight: sheetHeight,
              maxWidth: 400, // max-w-md
            ),
            decoration: BoxDecoration(
              color: PsyColors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(BorderRadiusValues.bottomSheet),
                topRight: Radius.circular(BorderRadiusValues.bottomSheet),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 60,
                  offset: const Offset(0, -10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Drag Handle
                GestureDetector(
                  onTap: onClose,
                  child: Container(
                    padding: const EdgeInsets.only(top: Spacing.md, bottom: Spacing.sm),
                    child: Container(
                      width: 48,
                      height: 6,
                      decoration: BoxDecoration(
                        color: PsyColors.gray300.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(BorderRadiusValues.full),
                      ),
                    ),
                  ),
                ),

                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Spacing.lg,
                    vertical: Spacing.md,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: FontSizes.xxl,
                            fontWeight: FontWeights.bold,
                            color: PsyColors.psyText,
                            letterSpacing: -0.5,
                          ),
                          textAlign: TextAlign.left,
                        ),
                      ),
                      IconButton(
                        onPressed: onClose,
                        icon: const Icon(
                          Icons.cancel,
                          size: 24,
                          color: PsyColors.psyGray,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: PsyColors.gray50,
                          shape: const CircleBorder(),
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(
                  height: 1,
                  thickness: 1,
                  color: Color(0xFFF9FAFB),
                ),

                // Content
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(Spacing.lg),
                    child: child,
                  ),
                ),
              ],
            ),
          )
            .animate(target: isOpen ? 1 : 0)
            .slideY(
              begin: 1,
              end: 0,
              duration: 400.ms,
              curve: const Cubic(0.16, 1, 0.3, 1),
            ),
        ),
      ],
    );
  }
}

