import 'package:flutter/material.dart';
import '../components/ui/page.dart';
import '../components/ui/header.dart';
import '../components/ui/input.dart';
import '../components/ui/button.dart';
import '../components/ui/toast.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';

class OnboardingActivateAccountScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onNext;

  const OnboardingActivateAccountScreen({
    super.key,
    required this.onBack,
    required this.onNext,
  });

  @override
  State<OnboardingActivateAccountScreen> createState() => _OnboardingActivateAccountScreenState();
}

class _OnboardingActivateAccountScreenState extends State<OnboardingActivateAccountScreen> {
  String email = '';
  bool isLoading = false;
  bool toastVisible = false;
  String toastMessage = '';

  void handleSendCode() {
    if (!email.contains('@') || email.length < 5) {
      setState(() {
        toastVisible = true;
        toastMessage = 'Please enter a valid email or ID.';
      });
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) setState(() => toastVisible = false);
      });
      return;
    }

    setState(() => isLoading = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => isLoading = false);
        widget.onNext();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PsyPage(
      child: Stack(
        children: [
          Column(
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
                          color: PsyColors.blue50,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          PsyIcons.shield,
                          size: 28,
                          color: PsyColors.blue600,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Activate Account',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Enter your registered employee email ID to receive your activation code.',
                        style: TextStyle(
                          fontSize: FontSizes.sm,
                          color: PsyColors.psyGray,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 32),
                      PsyInput(
                        label: 'Work Email / Employee ID',
                        placeholder: 'e.g. name@psy.com',
                        value: email,
                        onChanged: (val) => setState(() => email = val),
                        rightElement: const Icon(PsyIcons.mail, size: 18, color: PsyColors.psyGray),
                        height: 56,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(Spacing.xl),
                child: PsyButton(
                  text: 'Send Activation Code',
                  onPressed: handleSendCode,
                  isLoading: isLoading,
                  width: double.infinity,
                  height: 56,
                ),
              ),
            ],
          ),
          if (toastVisible)
            PsyToast(
              type: ToastType.error,
              message: toastMessage,
              visible: toastVisible,
              onClose: () => setState(() => toastVisible = false),
            ),
        ],
      ),
    );
  }
}

