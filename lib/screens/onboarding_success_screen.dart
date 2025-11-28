import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../components/ui/page.dart';
import '../components/ui/button.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';

class OnboardingSuccessScreen extends StatelessWidget {
  final VoidCallback onComplete;

  const OnboardingSuccessScreen({
    super.key,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return PsyPage(
      child: Container(
        color: PsyColors.psyGreen,
        child: Stack(
          children: [
            // Confetti decorations
            Positioned(
              top: 40,
              left: 40,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              )
                .animate(onPlay: (controller) => controller.repeat())
                .moveY(begin: 0, end: -20, duration: 1000.ms, curve: Curves.easeInOut)
                .then()
                .moveY(begin: -20, end: 0, duration: 1000.ms, curve: Curves.easeInOut),
            ),
            Positioned(
              bottom: 80,
              right: 40,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
              )
                .animate(onPlay: (controller) => controller.repeat())
                .fade(begin: 1, end: 0.5, duration: 1500.ms, curve: Curves.easeInOut),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * 0.33,
              right: MediaQuery.of(context).size.width * 0.25,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.yellow.withOpacity(0.6),
                  shape: BoxShape.circle,
                ),
              )
                .animate(onPlay: (controller) => controller.repeat())
                .scale(begin: const Offset(1, 1), end: const Offset(1.5, 1.5), duration: 1000.ms)
                .then()
                .scale(begin: const Offset(1.5, 1.5), end: const Offset(1, 1), duration: 1000.ms),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 128,
                    height: 128,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 25,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      PsyIcons.check,
                      size: 64,
                      color: PsyColors.psyGreen,
                    ),
                  )
                    .animate()
                    .scale(
                      begin: const Offset(0.5, 0.5),
                      end: const Offset(1, 1),
                      duration: 600.ms,
                      curve: Curves.elasticOut,
                    )
                    .fade(begin: 0, end: 1, duration: 600.ms),
                  const SizedBox(height: 32),
                  const Text(
                    "You're All Set!",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeights.bold,
                      color: Colors.white,
                    ),
                  )
                    .animate()
                    .fadeIn(delay: 300.ms, duration: 400.ms)
                    .slideY(begin: 0.2, end: 0, duration: 400.ms),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 250,
                    child: const Text(
                      'Your profile has been created successfully. Welcome to the team.',
                      style: TextStyle(
                        fontSize: FontSizes.sm,
                        color: Colors.white70,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    )
                      .animate()
                      .fadeIn(delay: 300.ms, duration: 400.ms)
                      .slideY(begin: 0.2, end: 0, duration: 400.ms),
                  ),
                ],
              ),
            ),

            // Button
            Positioned(
              bottom: 40,
              left: Spacing.xl,
              right: Spacing.xl,
              child: PsyButton(
                text: 'Go to Dashboard',
                onPressed: onComplete,
                width: double.infinity,
                height: 56,
                icon: const Icon(PsyIcons.arrowRight, size: 20, color: PsyColors.psyGreen),
              )
                .animate()
                .fadeIn(delay: 600.ms, duration: 400.ms)
                .slideY(begin: 0.5, end: 0, duration: 400.ms),
            ),
          ],
        ),
      ),
    );
  }
}

