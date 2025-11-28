import 'package:flutter/material.dart';
import '../components/ui/page.dart';
import '../components/ui/header.dart';
import '../components/ui/input.dart';
import '../components/ui/button.dart';
import '../components/ui/toast.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';

class OnboardingCreatePasswordScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onNext;

  const OnboardingCreatePasswordScreen({
    super.key,
    required this.onBack,
    required this.onNext,
  });

  @override
  State<OnboardingCreatePasswordScreen> createState() => _OnboardingCreatePasswordScreenState();
}

class _OnboardingCreatePasswordScreenState extends State<OnboardingCreatePasswordScreen> {
  bool showPass = false;
  String pass = '';
  String confirm = '';
  bool isLoading = false;
  bool toastVisible = false;
  String toastMessage = '';

  void handleSetPassword() {
    if (pass.length < 8) {
      setState(() {
        toastVisible = true;
        toastMessage = 'Password must be at least 8 characters.';
      });
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => toastVisible = false);
      });
      return;
    }
    if (pass != confirm) {
      setState(() {
        toastVisible = true;
        toastMessage = 'Passwords do not match.';
      });
      Future.delayed(const Duration(seconds: 2), () {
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
                          color: PsyColors.purple50,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          PsyIcons.lock,
                          size: 28,
                          color: PsyColors.purple600,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Secure Account',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Create a strong password to protect your employee data.',
                        style: TextStyle(
                          fontSize: FontSizes.sm,
                          color: PsyColors.psyGray,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Stack(
                        children: [
                          PsyInput(
                            label: 'New Password',
                            placeholder: 'Min. 8 characters',
                            value: pass,
                            onChanged: (val) => setState(() => pass = val),
                            obscureText: !showPass,
                            height: 56,
                          ),
                          Positioned(
                            right: 16,
                            top: 38,
                            child: IconButton(
                              icon: Icon(
                                showPass ? PsyIcons.eyeOff : PsyIcons.eye,
                                size: 20,
                                color: PsyColors.psyGray,
                              ),
                              onPressed: () => setState(() => showPass = !showPass),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      PsyInput(
                        label: 'Confirm Password',
                        placeholder: 'Re-enter password',
                        value: confirm,
                        onChanged: (val) => setState(() => confirm = val),
                        obscureText: !showPass,
                        height: 56,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(Spacing.xl),
                child: PsyButton(
                  text: 'Set Password',
                  onPressed: handleSetPassword,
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

