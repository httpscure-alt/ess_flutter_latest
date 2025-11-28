import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

/// Input component matching React Input
class PsyInput extends StatefulWidget {
  final String? label;
  final Widget? rightElement;
  final String? error;
  final String? placeholder;
  final String? value;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool enabled;
  final int? maxLines;
  final double? height;

  const PsyInput({
    super.key,
    this.label,
    this.rightElement,
    this.error,
    this.placeholder,
    this.value,
    this.onChanged,
    this.keyboardType,
    this.obscureText = false,
    this.enabled = true,
    this.maxLines,
    this.height,
  });

  @override
  State<PsyInput> createState() => _PsyInputState();
}

class _PsyInputState extends State<PsyInput> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void didUpdateWidget(PsyInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value && widget.value != _controller.text) {
      _controller.text = widget.value ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasError = widget.error != null && widget.error!.isNotEmpty;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null)
          Padding(
            padding: const EdgeInsets.only(left: Spacing.xs, bottom: Spacing.sm),
            child: Text(
              widget.label!,
              style: TextStyle(
                fontSize: FontSizes.sm,
                fontWeight: FontWeights.semibold,
                color: PsyColors.psyGray,
              ),
            ),
          ),
        Container(
          height: widget.height ?? 52,
          decoration: BoxDecoration(
            color: hasError 
                ? PsyColors.red50 
                : (_isFocused ? PsyColors.white : PsyColors.gray50),
            borderRadius: BorderRadius.circular(BorderRadiusValues.input),
            border: Border.all(
              color: hasError
                  ? PsyColors.red500
                  : (_isFocused ? PsyColors.psyGreen : Colors.transparent),
              width: 2,
            ),
            boxShadow: PsyShadows.innerSoft,
          ),
          child: Stack(
            children: [
              TextField(
                controller: _controller,
                focusNode: _focusNode,
                onChanged: widget.onChanged,
                keyboardType: widget.keyboardType,
                obscureText: widget.obscureText,
                enabled: widget.enabled,
                maxLines: widget.maxLines ?? 1,
                style: TextStyle(
                  fontSize: FontSizes.base,
                  fontWeight: FontWeights.medium,
                  color: PsyColors.psyText,
                ),
                decoration: InputDecoration(
                  hintText: widget.placeholder,
                  hintStyle: TextStyle(
                    color: PsyColors.gray400,
                    fontSize: FontSizes.base,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: Spacing.md,
                    vertical: widget.maxLines != null ? Spacing.md : 0,
                  ),
                ),
              ),
              if (widget.rightElement != null)
                Positioned(
                  right: Spacing.md,
                  top: 0,
                  bottom: 0,
                  child: Center(child: widget.rightElement!),
                ),
            ],
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(left: Spacing.xs, top: Spacing.xs),
            child: Text(
              widget.error!,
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

