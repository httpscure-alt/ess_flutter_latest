import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

/// Switch component matching React Switch
class PsySwitch extends StatelessWidget {
  final bool checked;
  final ValueChanged<bool> onChange;
  final String? label;
  final String? description;

  const PsySwitch({
    super.key,
    required this.checked,
    required this.onChange,
    this.label,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: Spacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (label != null)
                  Text(
                    label!,
                    style: const TextStyle(
                      fontSize: FontSizes.sm,
                      fontWeight: FontWeights.semibold,
                      color: PsyColors.psyText,
                    ),
                  ),
                if (description != null)
                  Padding(
                    padding: const EdgeInsets.only(top: Spacing.xs),
                    child: SizedBox(
                      width: 200,
                      child: Text(
                        description!,
                        style: const TextStyle(
                          fontSize: FontSizes.xs,
                          color: PsyColors.psyGray,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => onChange(!checked),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 48,
              height: 28,
              decoration: BoxDecoration(
                color: checked ? PsyColors.psyGreen : PsyColors.gray200,
                borderRadius: BorderRadius.circular(BorderRadiusValues.full),
                border: Border.all(
                  color: Colors.transparent,
                  width: 2,
                ),
              ),
              child: Stack(
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    left: checked ? 20 : 2,
                    top: 2,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

