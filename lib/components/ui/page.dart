import 'package:flutter/material.dart';
import '../../utils/colors.dart';

/// Page widget matching React Page component
class PsyPage extends StatelessWidget {
  final Widget child;
  final String? className;

  const PsyPage({
    super.key,
    required this.child,
    this.className,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: child,
    );
  }
}

