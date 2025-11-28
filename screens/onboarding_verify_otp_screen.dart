import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../components/ui/page.dart';
import '../components/ui/header.dart';
import '../components/ui/button.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';

class OnboardingVerifyOTPScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onNext;

  const OnboardingVerifyOTPScreen({
    super.key,
    required this.onBack,
    required this.onNext,
  });

  @override
  State<OnboardingVerifyOTPScreen> createState() => _OnboardingVerifyOTPScreenState();
}

class _OnboardingVerifyOTPScreenState extends State<OnboardingVerifyOTPScreen> {
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  bool isLoading = false;
  int timer = 30;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && timer > 0) {
        setState(() => timer--);
        _startTimer();
      }
    });
  }

  void handleChange(int index, String value) {
    if (value.isNotEmpty && !RegExp(r'^\d$').hasMatch(value)) return;
    
    _controllers[index].text = value;
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    }
  }

  void handleKeyDown(int index, RawKeyEvent event) {
    if (event is RawKeyDownEvent && event.logicalKey == LogicalKeyboardKey.backspace) {
      if (_controllers[index].text.isEmpty && index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }
  }

  void handleVerify() {
    final code = _controllers.map((c) => c.text).join('');
    if (code.length < 4) return;
    
    setState(() => isLoading = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => isLoading = false);
        widget.onNext();
      }
    });
  }

  @override
  void dispose() {
    for (var controller in _controllers) controller.dispose();
    for (var node in _focusNodes) node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isComplete = _controllers.every((c) => c.text.isNotEmpty);

    return PsyPage(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.sm),
            child: PsyHeader(
              leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
              onLeftClick: widget.onBack,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: Spacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: PsyColors.orange50,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      PsyIcons.smartphone,
                      size: 28,
                      color: PsyColors.orange500,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Verification',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeights.bold,
                      color: PsyColors.psyText,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "We've sent a 4-digit code to your email. Please enter it below to verify your identity.",
                    style: TextStyle(
                      fontSize: FontSizes.sm,
                      color: PsyColors.psyGray,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(4, (index) {
                      return SizedBox(
                        width: 64,
                        height: 64,
                        child: TextField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          maxLength: 1,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeights.bold,
                            color: PsyColors.psyText,
                          ),
                          decoration: InputDecoration(
                            counterText: '',
                            filled: true,
                            fillColor: PsyColors.gray50,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(color: PsyColors.gray100, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(color: PsyColors.psyGreen, width: 2),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(color: PsyColors.gray100, width: 1),
                            ),
                          ),
                          onChanged: (value) => handleChange(index, value),
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 32),
                  Center(
                    child: timer > 0
                        ? RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: FontSizes.sm,
                                color: PsyColors.psyGray,
                              ),
                              children: [
                                const TextSpan(text: 'Resend code in '),
                                TextSpan(
                                  text: '00:${timer < 10 ? '0$timer' : timer}',
                                  style: const TextStyle(
                                    fontWeight: FontWeights.bold,
                                    color: PsyColors.psyText,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : TextButton(
                            onPressed: () => setState(() => timer = 30),
                            child: const Text(
                              'Resend Code',
                              style: TextStyle(
                                fontSize: FontSizes.sm,
                                fontWeight: FontWeights.bold,
                                color: PsyColors.psyGreen,
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Spacing.xl),
            child: PsyButton(
              text: 'Verify Account',
              onPressed: isComplete ? handleVerify : null,
              isLoading: isLoading,
              enabled: isComplete,
              width: double.infinity,
              height: 56,
            ),
          ),
        ],
      ),
    );
  }
}

