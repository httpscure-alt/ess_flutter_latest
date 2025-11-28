import 'package:flutter/material.dart';
import '../components/ui/page.dart';
import '../components/ui/card.dart';
import '../components/ui/button.dart';
import '../components/ui/bottom_sheet.dart';
import '../components/ui/badge.dart';
import '../models/types.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';

class HomeScreen extends StatefulWidget {
  final Function(Tab, [Map<String, dynamic>?]) onNavigate;

  const HomeScreen({
    super.key,
    required this.onNavigate,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isNotificationsOpen = false;

  final List<Map<String, dynamic>> notifications = [
    {
      'id': 1,
      'title': 'Leave Approved',
      'msg': 'Annual leave Oct 28-29 approved.',
      'type': 'success',
      'time': '2h ago'
    },
    {
      'id': 2,
      'title': 'Payslip Ready',
      'msg': 'October 2023 payslip available.',
      'type': 'info',
      'time': '1d ago'
    },
    {
      'id': 3,
      'title': 'Medical Claim',
      'msg': 'Claim #44920 submitted.',
      'type': 'alert',
      'time': '2d ago'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PsyPage(
      child: Column(
        children: [
          // Header with Avatar and Bell
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => onNavigate(Tab.profile),
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: PsyColors.gray200,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: PsyShadows.soft,
                  ),
                  child: ClipOval(
                    child: Image.network(
                      'https://picsum.photos/200/200',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: PsyColors.gray100, width: 1),
                  boxShadow: PsyShadows.soft,
                ),
                child: Stack(
                  children: [
                    const Center(
                      child: Icon(PsyIcons.bell, size: 20, color: PsyColors.psyText),
                    ),
                    Positioned(
                      top: 8,
                      right: 10,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: PsyColors.red500,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting
                  const Text(
                    'Welcome Back, Tavip 👋',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeights.bold,
                      color: PsyColors.psyText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Status Chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildStatusChip(
                        icon: Icon(PsyIcons.clock, size: 14),
                        label: 'Clocked In 08:45',
                      ),
                      _buildStatusChip(
                        icon: Icon(PsyIcons.briefcase, size: 14),
                        label: 'Working Day',
                      ),
                      _buildStatusChip(
                        icon: Icon(PsyIcons.mapPin, size: 14),
                        label: 'Office',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Summary Card
                  PsyCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Your Summary',
                              style: TextStyle(
                                fontSize: FontSizes.xl,
                                fontWeight: FontWeights.bold,
                                color: PsyColors.psyText,
                              ),
                            ),
                            Icon(PsyIcons.sparkles, size: 16, color: PsyColors.psyGreen),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _buildSummaryMetric(
                                icon: Icon(PsyIcons.calendar, size: 20, color: PsyColors.orange500),
                                label: 'Leave Balance',
                                value: '12 Days',
                              ),
                            ),
                            Container(width: 1, height: 40, color: PsyColors.gray200),
                            Expanded(
                              child: _buildSummaryMetric(
                                icon: Icon(PsyIcons.fileText, size: 20, color: PsyColors.blue500),
                                label: 'Pending',
                                value: '2 Reqs',
                              ),
                            ),
                            Container(width: 1, height: 40, color: PsyColors.gray200),
                            Expanded(
                              child: _buildSummaryMetric(
                                icon: Icon(PsyIcons.checkCircle, size: 20, color: PsyColors.green500),
                                label: 'Today',
                                value: 'Present',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Quick Actions
                  const Text(
                    'Quick Actions',
                    style: TextStyle(
                      fontSize: FontSizes.lg,
                      fontWeight: FontWeights.bold,
                      color: PsyColors.psyText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.1,
                    children: [
                      _buildQuickActionCard(
                        icon: Icon(PsyIcons.calendar, size: 24),
                        label: 'Request Leave',
                        color: PsyColors.orange600,
                        bgColor: PsyColors.orange50,
                        onTap: () => onNavigate(Tab.timeHr, {'initialView': TimeHRView.leaveForm}),
                      ),
                      _buildQuickActionCard(
                        icon: Icon(PsyIcons.fileText, size: 24),
                        label: 'My Payslips',
                        color: PsyColors.blue600,
                        bgColor: PsyColors.blue50,
                        onTap: () => onNavigate(Tab.payroll, {'initialTab': 'payslips'}),
                      ),
                      _buildQuickActionCard(
                        icon: Icon(PsyIcons.clock, size: 24),
                        label: 'Attendance',
                        color: PsyColors.psyGreen,
                        bgColor: PsyColors.green50,
                        onTap: () => onNavigate(Tab.timeHr, {'initialView': TimeHRView.attendance}),
                      ),
                      _buildQuickActionCard(
                        icon: Icon(PsyIcons.heartPulse, size: 24),
                        label: 'Medical Claim',
                        color: PsyColors.red500,
                        bgColor: PsyColors.red50,
                        onTap: () => onNavigate(Tab.payroll, {'initialTab': 'medical'}),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Notifications Card
                  PsyCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Recent Updates',
                              style: TextStyle(
                                fontSize: FontSizes.sm,
                                fontWeight: FontWeights.bold,
                                color: PsyColors.psyText,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => setState(() => isNotificationsOpen = true),
                              child: Row(
                                children: [
                                  const Text(
                                    'View All',
                                    style: TextStyle(
                                      fontSize: FontSizes.xs,
                                      fontWeight: FontWeights.bold,
                                      color: PsyColors.psyGreen,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(PsyIcons.chevronRight, size: 14, color: PsyColors.psyGreen),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ...notifications.map((n) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: n['type'] == 'success'
                                      ? PsyColors.green100
                                      : n['type'] == 'info'
                                          ? PsyColors.blue100
                                          : PsyColors.orange100,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  n['type'] == 'success' ? PsyIcons.checkCircle : PsyIcons.info,
                                  size: 14,
                                  color: n['type'] == 'success'
                                      ? PsyColors.green600
                                      : n['type'] == 'info'
                                          ? PsyColors.blue600
                                          : PsyColors.orange600,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      n['title'],
                                      style: const TextStyle(
                                        fontSize: FontSizes.sm,
                                        fontWeight: FontWeights.semibold,
                                        color: PsyColors.psyText,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      n['msg'],
                                      style: const TextStyle(
                                        fontSize: FontSizes.xs,
                                        color: PsyColors.psyGray,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                n['time'],
                                style: const TextStyle(
                                  fontSize: FontSizes.xs,
                                  color: PsyColors.gray400,
                                ),
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Announcements Banner
                  Container(
                    padding: const EdgeInsets.all(Spacing.md),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF111827), Color(0xFF1F2937)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
                      boxShadow: PsyShadows.lg,
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -40,
                          top: -40,
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'NEWS',
                                style: TextStyle(
                                  fontSize: FontSizes.xs,
                                  fontWeight: FontWeights.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Company Townhall',
                              style: TextStyle(
                                fontSize: FontSizes.sm,
                                fontWeight: FontWeights.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Join us this Friday at 15:00 for the quarterly update.',
                              style: TextStyle(
                                fontSize: FontSizes.xs,
                                color: Color(0xFFD1D5DB),
                              ),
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
      ),
      // Notifications Bottom Sheet
      if (isNotificationsOpen)
        PsyBottomSheet(
          isOpen: isNotificationsOpen,
          onClose: () => setState(() => isNotificationsOpen = false),
          title: 'Notifications',
          child: Column(
            children: notifications.map((notif) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: notif['type'] == 'success'
                            ? PsyColors.green100
                            : notif['type'] == 'info'
                                ? PsyColors.blue100
                                : PsyColors.red100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        notif['type'] == 'success' ? PsyIcons.checkCircle : PsyIcons.info,
                        size: 20,
                        color: notif['type'] == 'success'
                            ? PsyColors.green600
                            : notif['type'] == 'info'
                                ? PsyColors.blue600
                                : PsyColors.red600,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notif['title'],
                            style: const TextStyle(
                              fontSize: FontSizes.sm,
                              fontWeight: FontWeights.bold,
                              color: PsyColors.psyText,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            notif['msg'],
                            style: const TextStyle(
                              fontSize: FontSizes.xs,
                              color: PsyColors.psyGray,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            notif['time'],
                            style: TextStyle(
                              fontSize: FontSizes.xs,
                              color: PsyColors.psyGray.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
    );
  }

  Widget _buildStatusChip({required Widget icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: PsyColors.blue50.withOpacity(0.5),
        borderRadius: BorderRadius.circular(BorderRadiusValues.full),
        border: Border.all(color: PsyColors.blue100.withOpacity(0.5)),
        boxShadow: PsyShadows.soft,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: FontSizes.xs,
              fontWeight: FontWeights.semibold,
              color: PsyColors.psyText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryMetric({
    required Widget icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: PsyColors.gray50,
            shape: BoxShape.circle,
          ),
          child: icon,
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: FontSizes.xs,
            fontWeight: FontWeights.semibold,
            color: PsyColors.psyGray,
            letterSpacing: 0.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: FontSizes.sm,
            fontWeight: FontWeights.bold,
            color: PsyColors.psyText,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildQuickActionCard({
    required Widget icon,
    required String label,
    required Color color,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
          border: Border.all(color: PsyColors.gray50),
          boxShadow: PsyShadows.soft,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: icon,
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                fontSize: FontSizes.xs,
                fontWeight: FontWeights.bold,
                color: PsyColors.psyText,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

