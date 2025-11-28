import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

class SelectOption {
  final String value;
  final String label;

  SelectOption({required this.value, required this.label});
}

/// Select component matching React Select
class PsySelect extends StatelessWidget {
  final String? label;
  final List<SelectOption> options;
  final String? error;
  final String? value;
  final ValueChanged<String?>? onChanged;
  final bool enabled;
  final double? height;

  const PsySelect({
    super.key,
    this.label,
    required this.options,
    this.error,
    this.value,
    this.onChanged,
    this.enabled = true,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final hasError = error != null && error!.isNotEmpty;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsets.only(left: Spacing.xs, bottom: Spacing.sm),
            child: Text(
              label!,
              style: TextStyle(
                fontSize: FontSizes.sm,
                fontWeight: FontWeights.semibold,
                color: PsyColors.psyGray,
              ),
            ),
          ),
        Container(
          height: height ?? 52,
          decoration: BoxDecoration(
            color: hasError ? PsyColors.red50 : PsyColors.gray50,
            borderRadius: BorderRadius.circular(BorderRadiusValues.input),
            border: Border.all(
              color: hasError ? PsyColors.red500 : Colors.transparent,
              width: 2,
            ),
            boxShadow: PsyShadows.innerSoft,
          ),
          child: Stack(
            children: [
              DropdownButtonFormField<String>(
                value: value,
                onChanged: enabled ? onChanged : null,
                items: options.map((option) {
                  return DropdownMenuItem<String>(
                    value: option.value,
                    child: Text(
                      option.label,
                      style: TextStyle(
                        fontSize: FontSizes.base,
                        fontWeight: FontWeights.medium,
                        color: PsyColors.psyText,
                      ),
                    ),
                  );
                }).toList(),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: Spacing.md,
                  ),
                ),
                style: TextStyle(
                  fontSize: FontSizes.base,
                  fontWeight: FontWeights.medium,
                  color: PsyColors.psyText,
                ),
              ),
              Positioned(
                right: Spacing.md,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    size: 12,
                    color: PsyColors.psyGray,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(left: Spacing.xs, top: Spacing.xs),
            child: Text(
              error!,
              style: TextStyle(
                fontSize: FontSizes.xs,
                fontWeight: FontWeights.medium,
                color: PsyColors.red500,
              ),
            ),
          ),
      ],
    );
  }
}

