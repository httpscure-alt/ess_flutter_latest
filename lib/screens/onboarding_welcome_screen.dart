import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../components/ui/page.dart';
import '../components/ui/button.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';

class OnboardingSlide {
  final int id;
  final String title;
  final String desc;
  final IconData icon;
  final Color color;

  OnboardingSlide({
    required this.id,
    required this.title,
    required this.desc,
    required this.icon,
    required this.color,
  });
}

class OnboardingWelcomeScreen extends StatefulWidget {
  final VoidCallback onNext;

  const OnboardingWelcomeScreen({
    super.key,
    required this.onNext,
  });

  @override
  State<OnboardingWelcomeScreen> createState() => _OnboardingWelcomeScreenState();
}

class _OnboardingWelcomeScreenState extends State<OnboardingWelcomeScreen> {
  int currentIndex = 0;

  final List<OnboardingSlide> slides = [
    OnboardingSlide(
      id: 1,
      title: "Welcome to Psy ESS",
      desc: "Your all-in-one employee portal. Manage your work life balance with ease and style.",
      icon: PsyIcons.sparkles,
      color: PsyColors.psyGreen,
    ),
    OnboardingSlide(
      id: 2,
      title: "Smart Payroll",
      desc: "View payslips, manage taxes, and submit reimbursement claims instantly.",
      icon: PsyIcons.wallet,
      color: PsyColors.blue500,
    ),
    OnboardingSlide(
      id: 3,
      title: "Time & Attendance",
      desc: "Clock in with biometrics, request leave, and track your shifts in real-time.",
      icon: PsyIcons.clock,
      color: PsyColors.orange500,
    ),
  ];

  void handleNext() {
    if (currentIndex < slides.length - 1) {
      setState(() => currentIndex++);
    } else {
      widget.onNext();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PsyPage(
      child: Container(
        color: Colors.white,
        child: Stack(
          children: [
            // Background Blobs
            Positioned(
              top: -MediaQuery.of(context).size.height * 0.2,
              right: -MediaQuery.of(context).size.width * 0.2,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.height * 0.5,
                decoration: BoxDecoration(
                  color: PsyColors.psyGreen.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: -MediaQuery.of(context).size.height * 0.1,
              left: -MediaQuery.of(context).size.width * 0.1,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.6,
                height: MediaQuery.of(context).size.height * 0.4,
                decoration: BoxDecoration(
                  color: PsyColors.blue500.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // Content
            Column(
              children: [
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Spacing.xl),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, animation) {
                          return SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.5, 0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                        child: Column(
                          key: ValueKey(currentIndex),
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 128,
                              height: 128,
                              decoration: BoxDecoration(
                                color: slides[currentIndex].color,
                                borderRadius: BorderRadius.circular(32),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 40,
                                    offset: const Offset(0, 20),
                                  ),
                                ],
                              ),
                              child: Icon(
                                slides[currentIndex].icon,
                                size: 64,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 40),
                            Text(
                              slides[currentIndex].title,
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeights.bold,
                                color: PsyColors.psyText,
                                height: 1.2,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: 260,
                              child: Text(
                                slides[currentIndex].desc,
                                style: const TextStyle(
                                  fontSize: FontSizes.sm,
                                  color: PsyColors.psyGray,
                                  height: 1.6,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Indicators and Button
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Spacing.xl,
                    vertical: Spacing.xl,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(slides.length, (idx) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 8,
                            width: idx == currentIndex ? 32 : 8,
                            decoration: BoxDecoration(
                              color: idx == currentIndex
                                  ? PsyColors.psyGreen
                                  : PsyColors.gray200,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: Spacing.xl),
                      PsyButton(
                        text: currentIndex == slides.length - 1
                            ? "Get Started"
                            : "Next",
                        onPressed: handleNext,
                        height: 56,
                        width: double.infinity,
                        icon: Icon(
                          currentIndex == slides.length - 1
                              ? PsyIcons.checkCircle
                              : PsyIcons.arrowRight,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

