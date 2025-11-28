import 'package:flutter/material.dart';
import '../components/ui/page.dart';
import '../components/ui/card.dart';
import '../components/ui/header.dart';
import '../components/ui/badge.dart';
import '../components/ui/button.dart';
import '../components/ui/toast.dart';
import '../components/ui/segmented_control.dart';
import '../models/types.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';

class ApprovalRequest {
  final int id;
  final String type;
  final String employee;
  final String category;
  final String date;
  final String? amount;
  final String? reason;
  final String status;

  ApprovalRequest({
    required this.id,
    required this.type,
    required this.employee,
    required this.category,
    required this.date,
    this.amount,
    this.reason,
    required this.status,
  });
}

class ApprovalsScreen extends StatefulWidget {
  final VoidCallback onBack;

  const ApprovalsScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<ApprovalsScreen> createState() => _ApprovalsScreenState();
}

class _ApprovalsScreenState extends State<ApprovalsScreen> {
  String activeTab = 'all';
  List<ApprovalRequest> requests = [
    ApprovalRequest(
      id: 1,
      type: 'leave',
      employee: 'Budi Santoso',
      category: 'Annual Leave',
      date: '24-25 Oct',
      reason: 'Family gathering in Bandung',
      status: 'pending',
    ),
    ApprovalRequest(
      id: 2,
      type: 'reimburse',
      employee: 'Siti Aminah',
      category: 'Transport',
      date: '22 Oct',
      amount: 'Rp 150.000',
      status: 'pending',
    ),
    ApprovalRequest(
      id: 3,
      type: 'timesheet',
      employee: 'Agus Setiawan',
      category: 'Overtime',
      date: '21 Oct',
      amount: '4 Hours',
      status: 'pending',
    ),
    ApprovalRequest(
      id: 4,
      type: 'leave',
      employee: 'Dewi Lestari',
      category: 'Sick Leave',
      date: '23 Oct',
      reason: 'Medical checkup',
      status: 'pending',
    ),
  ];

  bool toastVisible = false;
  ToastType toastType = ToastType.success;
  String toastMessage = '';

  void handleAction(int id, String action) {
    final req = requests.firstWhere((r) => r.id == id);
    setState(() {
      requests.removeWhere((r) => r.id == id);
    });

    final actionText = action == 'approve' ? 'Approved' : 'Rejected';
    setState(() {
      toastVisible = true;
      toastType = action == 'approve' ? ToastType.success : ToastType.error;
      toastMessage = 'Request for ${req.employee} $actionText';
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => toastVisible = false);
    });
  }

  List<ApprovalRequest> get filteredRequests {
    if (activeTab == 'all') return requests;
    return requests.where((r) => r.type == activeTab).toList();
  }

  @override
  Widget build(BuildContext context) {
    return PsyPage(
      child: Stack(
        children: [
          Column(
            children: [
              PsyHeader(
                leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
                onLeftClick: widget.onBack,
                title: 'Approvals',
                rightIcon: const Icon(PsyIcons.filter, size: 20, color: PsyColors.psyGray),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Spacing.xs),
                child: PsySegmentedControl(
                  value: activeTab,
                  onChange: (val) => setState(() => activeTab = val),
                  options: [
                    SegmentedOption(value: 'all', label: 'All'),
                    SegmentedOption(value: 'leave', label: 'Leave'),
                    SegmentedOption(value: 'reimburse', label: 'Claims'),
                    SegmentedOption(value: 'timesheet', label: 'Time'),
                  ],
                ),
              ),
              Expanded(
                child: filteredRequests.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(PsyIcons.check, size: 64, color: PsyColors.green200),
                            const SizedBox(height: 16),
                            const Text(
                              'All Caught Up!',
                              style: TextStyle(
                                fontSize: FontSizes.base,
                                fontWeight: FontWeights.medium,
                                color: PsyColors.psyGray,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'No pending requests found.',
                              style: TextStyle(
                                fontSize: FontSizes.xs,
                                color: PsyColors.psyGray,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.all(Spacing.md),
                        children: filteredRequests.map((req) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: PsyCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            req.employee,
                                            style: const TextStyle(
                                              fontSize: FontSizes.sm,
                                              fontWeight: FontWeights.bold,
                                              color: PsyColors.psyText,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            req.category,
                                            style: const TextStyle(
                                              fontSize: FontSizes.xs,
                                              color: PsyColors.psyGray,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const PsyBadge(status: BadgeStatus.pending),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: PsyColors.gray50,
                                      borderRadius: BorderRadius.circular(BorderRadiusValues.xl),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              req.date,
                                              style: const TextStyle(
                                                fontSize: FontSizes.xs,
                                                fontWeight: FontWeights.bold,
                                                color: PsyColors.psyText,
                                              ),
                                            ),
                                            if (req.amount != null)
                                              Text(
                                                req.amount!,
                                                style: const TextStyle(
                                                  fontSize: FontSizes.xs,
                                                  fontWeight: FontWeights.bold,
                                                  color: PsyColors.psyGreen,
                                                ),
                                              ),
                                          ],
                                        ),
                                        if (req.reason != null) ...[
                                          const SizedBox(height: 4),
                                          Text(
                                            '"${req.reason}"',
                                            style: const TextStyle(
                                              fontSize: FontSizes.xs,
                                              color: PsyColors.psyGray,
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: PsyButton(
                                          text: 'Reject',
                                          variant: ButtonVariant.secondary,
                                          onPressed: () => handleAction(req.id, 'reject'),
                                          height: 40,
                                          icon: const Icon(PsyIcons.x, size: 16, color: PsyColors.red500),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: PsyButton(
                                          text: 'Approve',
                                          onPressed: () => handleAction(req.id, 'approve'),
                                          height: 40,
                                          icon: const Icon(PsyIcons.check, size: 16, color: Colors.white),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
              ),
            ],
          ),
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
}

