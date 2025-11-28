import 'package:flutter/material.dart';
import '../components/ui/page.dart';
import '../components/ui/header.dart';
import '../components/ui/input.dart';
import '../components/ui/button.dart';
import '../components/ui/toast.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';

class OnboardingProfileSetupScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onNext;

  const OnboardingProfileSetupScreen({
    super.key,
    required this.onBack,
    required this.onNext,
  });

  @override
  State<OnboardingProfileSetupScreen> createState() => _OnboardingProfileSetupScreenState();
}

class _OnboardingProfileSetupScreenState extends State<OnboardingProfileSetupScreen> {
  String fullName = '';
  String role = '';
  bool isLoading = false;
  bool toastVisible = false;
  String toastMessage = '';

  void handleComplete() {
    if (fullName.isEmpty || role.isEmpty) {
      setState(() {
        toastVisible = true;
        toastMessage = 'Please fill in all fields.';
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
                          color: PsyColors.psyGreen.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          PsyIcons.user,
                          size: 28,
                          color: PsyColors.psyGreen,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Profile Setup',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Let's get to know you better. Enter your details below.",
                        style: TextStyle(
                          fontSize: FontSizes.sm,
                          color: PsyColors.psyGray,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            // Handle photo upload
                          },
                          child: Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              color: PsyColors.gray50,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: PsyColors.gray200,
                                width: 2,
                                style: BorderStyle.solid,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(PsyIcons.camera, size: 24, color: PsyColors.gray400),
                                const SizedBox(height: 4),
                                const Text(
                                  'Add Photo',
                                  style: TextStyle(
                                    fontSize: FontSizes.xs,
                                    fontWeight: FontWeights.medium,
                                    color: PsyColors.gray400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      PsyInput(
                        label: 'Full Name',
                        placeholder: 'e.g. Tavip Pramudya',
                        value: fullName,
                        onChanged: (val) => setState(() => fullName = val),
                        height: 56,
                      ),
                      const SizedBox(height: 16),
                      PsyInput(
                        label: 'Job Title',
                        placeholder: 'e.g. Product Designer',
                        value: role,
                        onChanged: (val) => setState(() => role = val),
                        rightElement: const Icon(PsyIcons.briefcase, size: 18, color: PsyColors.psyGray),
                        height: 56,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(Spacing.xl),
                child: PsyButton(
                  text: 'Complete Setup',
                  onPressed: handleComplete,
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

