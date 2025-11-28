import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/spacing.dart';

/// TextArea component matching React TextArea
class PsyTextArea extends StatefulWidget {
  final String? label;
  final String? error;
  final String? placeholder;
  final String? value;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final int? minLines;

  const PsyTextArea({
    super.key,
    this.label,
    this.error,
    this.placeholder,
    this.value,
    this.onChanged,
    this.enabled = true,
    this.minLines = 5,
  });

  @override
  State<PsyTextArea> createState() => _PsyTextAreaState();
}

class _PsyTextAreaState extends State<PsyTextArea> {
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
  void didUpdateWidget(PsyTextArea oldWidget) {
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
          constraints: const BoxConstraints(minHeight: 120),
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
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            onChanged: widget.onChanged,
            enabled: widget.enabled,
            maxLines: null,
            minLines: widget.minLines,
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
              contentPadding: const EdgeInsets.all(Spacing.md),
            ),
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

