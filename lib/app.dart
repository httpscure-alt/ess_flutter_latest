import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'models/types.dart';
import 'screens/onboarding_welcome_screen.dart';
import 'screens/onboarding_activate_account_screen.dart';
import 'screens/onboarding_verify_otp_screen.dart';
import 'screens/onboarding_create_password_screen.dart';
import 'screens/onboarding_profile_setup_screen.dart';
import 'screens/onboarding_success_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/payroll_screen.dart';
import 'screens/time_hr_screen.dart';
import 'screens/approvals_screen.dart';
import 'screens/profile_screen.dart';
import 'utils/colors.dart';
import 'utils/spacing.dart';
import 'utils/icons.dart';

/// Main App widget converted from App.tsx
class EssApp extends StatefulWidget {
  const EssApp({super.key});

  @override
  State<EssApp> createState() => _EssAppState();
}

class _EssAppState extends State<EssApp> {
  // Auth State
  bool isAuthenticated = false;
  
  // Onboarding State
  bool isOnboarding = false;
  int onboardingStep = 0;

  // Navigation State
  Tab activeTab = Tab.home;
  Map<String, dynamic> viewParams = {};

  void navigate(Tab tab, [Map<String, dynamic>? params]) {
    setState(() {
      activeTab = tab;
      viewParams = params ?? {};
    });
  }

  void handleLoginSuccess() {
    setState(() {
      isAuthenticated = true;
      activeTab = Tab.home;
    });
  }

  void handleLogout() {
    setState(() {
      isAuthenticated = false;
      activeTab = Tab.home;
    });
  }

  void handleStartOnboarding() {
    setState(() {
      isOnboarding = true;
      onboardingStep = 0;
    });
  }

  void handleOnboardingNext() {
    setState(() {
      onboardingStep++;
    });
  }

  void handleOnboardingBack() {
    setState(() {
      if (onboardingStep == 0) {
        isOnboarding = false;
      } else {
        onboardingStep--;
      }
    });
  }

  void handleOnboardingComplete() {
    setState(() {
      isOnboarding = false;
      isAuthenticated = true;
      activeTab = Tab.home;
    });
  }

  Widget _renderScreen() {
    switch (activeTab) {
      case Tab.home:
        return HomeScreen(
          key: const ValueKey('home'),
          onNavigate: navigate,
        );
      case Tab.payroll:
        return PayrollScreen(
          key: const ValueKey('payroll'),
          initialTab: viewParams['initialTab'],
        );
      case Tab.timeHr:
        return TimeHRScreen(
          key: const ValueKey('timehr'),
          initialView: viewParams['initialView'],
        );
      case Tab.profile:
        return ProfileScreen(
          key: const ValueKey('profile'),
          initialSubPage: viewParams['initialSubPage'],
          onLogout: handleLogout,
        );
      case Tab.approvals:
        return ApprovalsScreen(
          key: const ValueKey('approvals'),
          onBack: () => navigate(Tab.home),
        );
    }
  }

  Widget _renderOnboardingScreen() {
    switch (onboardingStep) {
      case 0:
        return OnboardingWelcomeScreen(onNext: handleOnboardingNext);
      case 1:
        return OnboardingActivateAccountScreen(
          onBack: handleOnboardingBack,
          onNext: handleOnboardingNext,
        );
      case 2:
        return OnboardingVerifyOTPScreen(
          onBack: handleOnboardingBack,
          onNext: handleOnboardingNext,
        );
      case 3:
        return OnboardingCreatePasswordScreen(
          onBack: handleOnboardingBack,
          onNext: handleOnboardingNext,
        );
      case 4:
        return OnboardingProfileSetupScreen(
          onBack: handleOnboardingBack,
          onNext: handleOnboardingNext,
        );
      case 5:
        return OnboardingSuccessScreen(
          onComplete: handleOnboardingComplete,
        );
      default:
        return OnboardingWelcomeScreen(onNext: handleOnboardingNext);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Psy ESS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: PsyColors.psyGreen,
        scaffoldBackgroundColor: PsyColors.psyBg,
        fontFamily: 'System',
      ),
      home: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = 400.0; // max-w-md
          final screenWidth = constraints.maxWidth;
          final containerWidth = screenWidth > maxWidth ? maxWidth : screenWidth;
          
          return Center(
            child: SizedBox(
              width: containerWidth,
              child: _buildContent(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    // Onboarding Flow
    if (isOnboarding) {
      return Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.white,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (child, animation) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.2, 0),
                end: Offset.zero,
              ).animate(animation),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: _renderOnboardingScreen(),
        ),
      );
    }

    // Login Flow
    if (!isAuthenticated) {
      return Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.white,
        child: LoginScreen(
          onLoginSuccess: handleLoginSuccess,
          onStartOnboarding: handleStartOnboarding,
        ),
      );
    }

    // Main App Flow
    return Container(
      height: double.infinity,
      width: double.infinity,
      color: PsyColors.psyBg,
      child: Stack(
        children: [
          // Screen Content
          Positioned.fill(
            bottom: activeTab != Tab.approvals ? 100 : 0,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.01),
                    end: Offset.zero,
                  ).animate(animation),
                  child: FadeTransition(
                    opacity: animation,
                    child: child,
                  ),
                );
              },
              child: Padding(
                key: ValueKey(activeTab),
                padding: const EdgeInsets.all(Spacing.lg),
                child: _renderScreen(),
              ),
            ),
          ),

          // Bottom Navigation
          if (activeTab != Tab.approvals)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _buildBottomNavigation(),
            ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: PsyColors.gray100, width: 1),
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: PsyShadows.bottomNav,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.lg,
        vertical: Spacing.md,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNavItem(
            icon: Icon(PsyIcons.home, size: 24),
            label: 'Home',
            isActive: activeTab == Tab.home,
            onTap: () => navigate(Tab.home),
          ),
          _buildNavItem(
            icon: Icon(PsyIcons.wallet, size: 24),
            label: 'Finance',
            isActive: activeTab == Tab.payroll,
            onTap: () => navigate(Tab.payroll),
          ),
          // Floating Action Button
          Transform.translate(
            offset: const Offset(0, -32),
            child: GestureDetector(
              onTap: () => navigate(Tab.timeHr),
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: PsyColors.psyGreen,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: PsyColors.psyBg,
                    width: 4,
                  ),
                  boxShadow: PsyShadows.psyGreenShadow40,
                ),
                child: const Icon(
                  PsyIcons.plus,
                  size: 32,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          _buildNavItem(
            icon: Icon(PsyIcons.clock, size: 24),
            label: 'Time',
            isActive: activeTab == Tab.timeHr,
            onTap: () => navigate(Tab.timeHr),
          ),
          _buildNavItem(
            icon: Icon(PsyIcons.user, size: 24),
            label: 'Profile',
            isActive: activeTab == Tab.profile,
            onTap: () => navigate(Tab.profile),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required Widget icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minWidth: 60),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: isActive ? PsyColors.psyGreen : PsyColors.psyGray,
              ),
              child: icon,
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: FontSizes.xs,
                fontWeight: FontWeights.medium,
                color: isActive ? PsyColors.psyGreen : PsyColors.psyGray,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}

