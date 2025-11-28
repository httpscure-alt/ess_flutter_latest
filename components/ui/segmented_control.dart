import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

class SegmentedOption {
  final String value;
  final String label;

  SegmentedOption({required this.value, required this.label});
}

/// SegmentedControl component matching React SegmentedControl
class PsySegmentedControl extends StatelessWidget {
  final List<SegmentedOption> options;
  final String value;
  final ValueChanged<String> onChange;

  const PsySegmentedControl({
    super.key,
    required this.options,
    required this.value,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: PsyColors.gray100,
        borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
      ),
      child: Row(
        children: options.map((opt) {
          final isSelected = opt.value == value;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChange(opt.value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? PsyColors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(BorderRadiusValues.xl),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : null,
                  border: isSelected
                      ? Border.all(
                          color: Colors.black.withOpacity(0.05),
                          width: 1,
                        )
                      : null,
                ),
                child: Text(
                  opt.label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: FontSizes.xs,
                    fontWeight: FontWeights.bold,
                    color: isSelected ? PsyColors.psyText : PsyColors.psyGray,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

