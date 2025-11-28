import 'package:flutter/material.dart';
import '../components/ui/page.dart';
import '../components/ui/card.dart';
import '../components/ui/button.dart';
import '../components/ui/input.dart';
import '../components/ui/select.dart';
import '../components/ui/header.dart';
import '../components/ui/toast.dart';
import '../components/ui/bottom_sheet.dart';
import '../components/ui/badge.dart';
import '../components/ui/switch.dart';
import '../components/ui/textarea.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';

enum ProfileView { menu, personal, family, docs, bank, tax, security, gemini }

class ProfileScreen extends StatefulWidget {
  final String? initialSubPage;
  final VoidCallback? onLogout;

  const ProfileScreen({
    super.key,
    this.initialSubPage,
    this.onLogout,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  ProfileView view = ProfileView.menu;
  bool toastVisible = false;
  ToastType toastType = ToastType.success;
  String toastMessage = '';

  @override
  void initState() {
    super.initState();
    if (widget.initialSubPage == 'gemini') {
      view = ProfileView.gemini;
    } else if (widget.initialSubPage == 'dependent_form') {
      view = ProfileView.family;
    }
  }

  void showToast(ToastType type, String message) {
    setState(() {
      toastVisible = true;
      toastType = type;
      toastMessage = message;
    });
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => toastVisible = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PsyPage(
      child: Stack(
        children: [
          _buildView(),
          if (toastVisible)
            PsyToast(
              type: toastType,
              message: toastMessage,
              visible: toastVisible,
              onClose: () => setState(() => toastVisible = false),
            ),
        ],
      ),
    );
  }

  Widget _buildView() {
    switch (view) {
      case ProfileView.personal:
        return _buildPersonalView();
      case ProfileView.family:
        return _buildFamilyView();
      case ProfileView.docs:
        return _buildDocsView();
      case ProfileView.bank:
        return _buildBankView();
      case ProfileView.tax:
        return _buildTaxView();
      case ProfileView.security:
        return _buildSecurityView();
      case ProfileView.gemini:
        return _buildGeminiView();
      default:
        return _buildMenuView();
    }
  }

  Widget _buildMenuView() {
    return Column(
      children: [
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'My Profile',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeights.bold,
                color: PsyColors.psyText,
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
        const SizedBox(height: 32),
        Column(
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: PsyColors.gray200,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: PsyShadows.lg,
              ),
              child: ClipOval(
                child: Image.network(
                  'https://picsum.photos/200/200',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Tavip Pramudya',
              style: TextStyle(
                fontSize: FontSizes.xl,
                fontWeight: FontWeights.bold,
                color: PsyColors.psyText,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Product Designer • ID: #882910',
              style: TextStyle(
                fontSize: FontSizes.sm,
                color: PsyColors.psyGray,
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildMenuSection(
                  'Account Settings',
                  [
                    _buildMenuItem(
                      'Personal Information',
                      PsyIcons.user,
                      () => setState(() => view = ProfileView.personal),
                    ),
                    _buildMenuItem(
                      'Family & Dependents',
                      PsyIcons.users,
                      () => setState(() => view = ProfileView.family),
                    ),
                    _buildMenuItem(
                      'Government Documents',
                      PsyIcons.fileText,
                      () => setState(() => view = ProfileView.docs),
                      badge: 'Action Needed',
                    ),
                  ],
                ),
                _buildMenuSection(
                  'Financial & Tax',
                  [
                    _buildMenuItem(
                      'Bank Accounts',
                      PsyIcons.landmark,
                      () => setState(() => view = ProfileView.bank),
                    ),
                    _buildMenuItem(
                      'Tax Configuration',
                      PsyIcons.dollarSign,
                      () => setState(() => view = ProfileView.tax),
                    ),
                  ],
                ),
                _buildMenuSection(
                  'System',
                  [
                    _buildMenuItem(
                      'Security & Access',
                      PsyIcons.shield,
                      () => setState(() => view = ProfileView.security),
                    ),
                    _buildMenuItem(
                      'AI HR Assistant',
                      PsyIcons.helpCircle,
                      () => setState(() => view = ProfileView.gemini),
                      color: PsyColors.psyGreen,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                PsyButton(
                  text: 'Log Out',
                  variant: ButtonVariant.ghost,
                  onPressed: widget.onLogout,
                  icon: const Icon(PsyIcons.logOut, size: 18, color: PsyColors.red500),
                  width: double.infinity,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Spacing.xs, vertical: Spacing.sm),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: FontSizes.xs,
              fontWeight: FontWeights.bold,
              color: PsyColors.psyGray,
              letterSpacing: 1.2,
            ),
          ),
        ),
        ...items,
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildMenuItem(String label, IconData icon, VoidCallback onTap, {String? badge, Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(Spacing.md),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(BorderRadiusValues.xl),
            border: Border.all(color: PsyColors.gray100),
            boxShadow: PsyShadows.soft,
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: color ?? PsyColors.psyGray),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: FontSizes.sm,
                    fontWeight: FontWeights.medium,
                    color: PsyColors.psyText,
                  ),
                ),
              ),
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: PsyColors.orange100,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    badge,
                    style: const TextStyle(
                      fontSize: FontSizes.xs,
                      fontWeight: FontWeights.bold,
                      color: PsyColors.orange600,
                    ),
                  ),
                ),
              const SizedBox(width: 8),
              const Icon(PsyIcons.chevronRight, size: 16, color: PsyColors.psyGray),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPersonalView() {
    return Column(
      children: [
        PsyHeader(
          leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
          onLeftClick: () => setState(() => view = ProfileView.menu),
          title: 'Personal Details',
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.md),
            child: Column(
              children: [
                PsyCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Basic Information',
                        style: TextStyle(
                          fontSize: FontSizes.base,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const _InfoRow(label: 'Full Name', value: 'Tavip Pramudya'),
                      const _InfoRow(label: 'Date of Birth', value: '1995-08-15'),
                      const _InfoRow(label: 'Gender', value: 'Male'),
                      const _InfoRow(label: 'Marital Status', value: 'Single'),
                      const _InfoRow(label: 'Nationality', value: 'Indonesian'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                PsyCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Contact Information',
                        style: TextStyle(
                          fontSize: FontSizes.base,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const _InfoRow(label: 'Email', value: 'tavip.p@psy.com'),
                      const _InfoRow(label: 'Phone', value: '081234567890'),
                      const _InfoRow(label: 'Address', value: 'Jl. Sudirman No. 45, Jakarta Selatan'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFamilyView() {
    return Column(
      children: [
        PsyHeader(
          leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
          onLeftClick: () => setState(() => view = ProfileView.menu),
          title: 'Family & Dependents',
          rightIcon: const Icon(PsyIcons.plus, size: 24, color: PsyColors.psyGreen),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.md),
            child: Column(
              children: [
                PsyCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Ratna Sari',
                                style: TextStyle(
                                  fontSize: FontSizes.base,
                                  fontWeight: FontWeights.bold,
                                  color: PsyColors.psyText,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'spouse • Born 1996-05-12',
                                style: TextStyle(
                                  fontSize: FontSizes.xs,
                                  color: PsyColors.psyGray,
                                ),
                              ),
                            ],
                          ),
                          const PsyBadge(status: BadgeStatus.active),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDocsView() {
    return Column(
      children: [
        PsyHeader(
          leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
          onLeftClick: () => setState(() => view = ProfileView.menu),
          title: 'Government Documents',
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.md),
            child: Column(
              children: [
                PsyCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'KTP (ID Card)',
                        style: TextStyle(
                          fontSize: FontSizes.base,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Status: Pending',
                        style: TextStyle(
                          fontSize: FontSizes.sm,
                          color: PsyColors.psyGray,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBankView() {
    return Column(
      children: [
        PsyHeader(
          leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
          onLeftClick: () => setState(() => view = ProfileView.menu),
          title: 'Bank Accounts',
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.md),
            child: Column(
              children: [
                PsyCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'BCA - 1234567890',
                        style: TextStyle(
                          fontSize: FontSizes.base,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Primary Account',
                        style: TextStyle(
                          fontSize: FontSizes.sm,
                          color: PsyColors.psyGray,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTaxView() {
    return Column(
      children: [
        PsyHeader(
          leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
          onLeftClick: () => setState(() => view = ProfileView.menu),
          title: 'Tax Configuration',
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.md),
            child: Column(
              children: [
                PsyCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Tax Status',
                        style: TextStyle(
                          fontSize: FontSizes.base,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'TK/0 - Single, No Dependents',
                        style: TextStyle(
                          fontSize: FontSizes.sm,
                          color: PsyColors.psyGray,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSecurityView() {
    return Column(
      children: [
        PsyHeader(
          leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
          onLeftClick: () => setState(() => view = ProfileView.menu),
          title: 'Security & Access',
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.md),
            child: Column(
              children: [
                PsyCard(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Biometric Login',
                            style: TextStyle(
                              fontSize: FontSizes.base,
                              fontWeight: FontWeights.medium,
                              color: PsyColors.psyText,
                            ),
                          ),
                          PsySwitch(
                            value: true,
                            onChanged: (val) {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGeminiView() {
    return Column(
      children: [
        PsyHeader(
          leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
          onLeftClick: () => setState(() => view = ProfileView.menu),
          title: 'AI HR Assistant',
        ),
        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(PsyIcons.helpCircle, size: 64, color: PsyColors.psyGreen),
                const SizedBox(height: 16),
                const Text(
                  'AI HR Assistant',
                  style: TextStyle(
                    fontSize: FontSizes.xl,
                    fontWeight: FontWeights.bold,
                    color: PsyColors.psyText,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Chat with our AI assistant for HR questions',
                  style: TextStyle(
                    fontSize: FontSizes.sm,
                    color: PsyColors.psyGray,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: FontSizes.sm,
                color: PsyColors.psyGray,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: FontSizes.sm,
                fontWeight: FontWeights.medium,
                color: PsyColors.psyText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

