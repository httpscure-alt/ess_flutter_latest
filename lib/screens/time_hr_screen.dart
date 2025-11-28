import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'dart:async';
import '../components/ui/page.dart';
import '../components/ui/card.dart';
import '../components/ui/button.dart';
import '../components/ui/input.dart';
import '../components/ui/select.dart';
import '../components/ui/header.dart';
import '../components/ui/toast.dart';
import '../components/ui/segmented_control.dart';
import '../components/ui/bottom_sheet.dart';
import '../components/ui/badge.dart';
import '../components/ui/textarea.dart';
import '../models/types.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/icons.dart';
import 'package:intl/intl.dart';

class TimeHRScreen extends StatefulWidget {
  final TimeHRView? initialView;

  const TimeHRScreen({
    super.key,
    this.initialView,
  });

  @override
  State<TimeHRScreen> createState() => _TimeHRScreenState();
}

class _TimeHRScreenState extends State<TimeHRScreen> {
  TimeHRView view = TimeHRView.attendance;
  String activeTab = 'attendance';

  // Attendance State
  String activeDate = '23';
  String clockStatus = 'in';
  DateTime currentTime = DateTime.now();
  Timer? _timer;

  // Visit State
  String visitStatus = 'idle';
  Map<String, dynamic>? activeVisit;

  // Camera / Biometric State
  bool showBiometric = false;
  String? pendingClockAction;
  CameraController? _cameraController;
  bool isCameraLoading = false;

  // Editor State
  bool isEditorOpen = false;
  Map<String, dynamic>? selectedEntry;
  bool isSaving = false;

  // Shift Info State
  bool isShiftInfoOpen = false;

  // Forms State
  Map<String, dynamic> leaveForm = {
    'type': 'annual',
    'startDate': '',
    'endDate': '',
    'reason': '',
  };

  Map<String, dynamic> visitForm = {
    'client': '',
    'location': '',
    'purpose': '',
    'date': '',
  };

  bool toastVisible = false;
  ToastType toastType = ToastType.success;
  String toastMessage = '';

  // Mock Data
  final Map<String, List<Map<String, dynamic>>> timesheetDataMap = {
    '21': [
      {
        'id': '1',
        'client': 'Alpha Corp',
        'task': 'Requirement Gathering',
        'timeRange': '09:00 - 11:00',
        'duration': '2h 00m'
      }
    ],
    '23': [
      {
        'id': '4',
        'client': 'BNI Corporate',
        'task': 'Training Session - Batch 1',
        'timeRange': '09:00 - 12:00',
        'duration': '3h 00m'
      },
      {
        'id': '6',
        'client': 'Internal',
        'task': 'Daily Standup & Admin',
        'timeRange': '16:00 - 17:00',
        'duration': '1h 00m'
      }
    ],
  };

  final List<Map<String, dynamic>> leaveHistory = [
    {'id': 1, 'type': 'Annual Leave', 'dates': 'Dec 24 - Dec 26', 'days': '3 Days', 'status': 'pending'},
    {'id': 2, 'type': 'Sick Leave', 'dates': 'Sep 12', 'days': '1 Day', 'status': 'approved'},
    {'id': 3, 'type': 'Annual Leave', 'dates': 'Aug 01 - Aug 05', 'days': '5 Days', 'status': 'approved'},
  ];

  final List<Map<String, dynamic>> attendanceHistory = [
    {'date': 'Oct 23', 'in': '08:55', 'out': '17:30', 'total': '8h 35m', 'status': 'Normal'},
    {'date': 'Oct 22', 'in': '09:10', 'out': '18:00', 'total': '8h 50m', 'status': 'Late'},
    {'date': 'Oct 21', 'in': '08:45', 'out': '17:00', 'total': '8h 15m', 'status': 'Normal'},
    {'date': 'Oct 20', 'in': '--:--', 'out': '--:--', 'total': '0h 00m', 'status': 'Absent'},
  ];

  @override
  void initState() {
    super.initState();
    if (widget.initialView != null) {
      view = widget.initialView!;
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => currentTime = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cameraController?.dispose();
    super.dispose();
  }

  String formatTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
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

  Future<void> startCamera() async {
    setState(() => isCameraLoading = true);
    try {
      final cameras = await availableCameras();
      _cameraController = CameraController(
        cameras.first,
        ResolutionPreset.medium,
      );
      await _cameraController!.initialize();
      setState(() => isCameraLoading = false);
    } catch (e) {
      setState(() {
        isCameraLoading = false;
        showBiometric = false;
        pendingClockAction = null;
      });
      showToast(ToastType.error, 'Unable to access camera. Please allow permissions.');
    }
  }

  void stopCamera() {
    _cameraController?.dispose();
    _cameraController = null;
  }

  void initiateClockAction(String status) {
    setState(() {
      pendingClockAction = status;
      showBiometric = true;
    });
    startCamera();
  }

  void handleCaptureAndClock() {
    if (_cameraController == null || pendingClockAction == null) return;

    setState(() => isSaving = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          isSaving = false;
          stopCamera();
          showBiometric = false;
          clockStatus = pendingClockAction!;
          pendingClockAction = null;
        });
        showToast(
          ToastType.success,
          pendingClockAction == 'in' ? 'Successfully Clocked In!' : 'Successfully Clocked Out!',
        );
      }
    });
  }

  void cancelClockAction() {
    stopCamera();
    setState(() {
      showBiometric = false;
      pendingClockAction = null;
    });
  }

  void handleSaveTimesheet() {
    setState(() => isSaving = true);
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          isSaving = false;
          isEditorOpen = false;
        });
        showToast(ToastType.success, selectedEntry != null ? 'Entry updated successfully!' : 'New entry added!');
      }
    });
  }

  void handleSubmitLeave() {
    if (leaveForm['startDate']!.isEmpty || leaveForm['endDate']!.isEmpty || leaveForm['reason']!.isEmpty) {
      showToast(ToastType.error, 'Please fill in all mandatory fields.');
      return;
    }
    setState(() => isSaving = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          isSaving = false;
          view = TimeHRView.attendance;
          activeTab = 'time-off';
        });
        showToast(ToastType.success, 'Leave Request Submitted!');
      }
    });
  }

  void handleSubmitVisit() {
    if (visitForm['client']!.isEmpty || visitForm['location']!.isEmpty) {
      showToast(ToastType.error, 'Please fill in client and location.');
      return;
    }
    setState(() => isSaving = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          isSaving = false;
          visitStatus = 'active';
          activeVisit = {
            'client': visitForm['client'],
            'location': visitForm['location'],
            'startTime': DateTime.now(),
          };
          view = TimeHRView.attendance;
        });
        showToast(ToastType.success, 'Checked In to Official Visit!');
      }
    });
  }

  void handleEndVisit() {
    setState(() => isSaving = true);
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          isSaving = false;
          visitStatus = 'idle';
          activeVisit = null;
        });
        showToast(ToastType.success, 'Visit Ended & Logged successfully.');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (view == TimeHRView.leaveForm) {
      return _buildLeaveForm();
    } else if (view == TimeHRView.visitForm) {
      return _buildVisitForm();
    } else if (view == TimeHRView.attendanceHistory) {
      return _buildAttendanceHistory();
    } else {
      return _buildMainView();
    }
  }

  Widget _buildMainView() {
    return PsyPage(
      child: Stack(
        children: [
          Column(
            children: [
              PsyHeader(
                title: 'My Time',
                rightIcon: const Icon(PsyIcons.calendar, size: 20, color: PsyColors.psyGray),
                onRightClick: () => setState(() => isShiftInfoOpen = true),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Spacing.xs),
                child: PsySegmentedControl(
                  value: activeTab,
                  onChange: (val) => setState(() => activeTab = val),
                  options: [
                    SegmentedOption(value: 'attendance', label: 'Attendance'),
                    SegmentedOption(value: 'time-off', label: 'Time Off'),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(Spacing.md),
                  child: activeTab == 'attendance' ? _buildAttendanceTab() : _buildTimeOffTab(),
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
          if (showBiometric) _buildBiometricOverlay(),
          if (isEditorOpen) _buildTimesheetEditor(),
          if (isShiftInfoOpen) _buildShiftInfoSheet(),
        ],
      ),
    );
  }

  Widget _buildAttendanceTab() {
    return Column(
      children: [
        // Week Navigation
        Container(
          padding: const EdgeInsets.all(Spacing.sm),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
            border: Border.all(color: PsyColors.gray100),
            boxShadow: PsyShadows.soft,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'].asMap().entries.map((entry) {
              final i = entry.key;
              final day = entry.value;
              final date = (21 + i).toString();
              final isActive = activeDate == date;
              return GestureDetector(
                onTap: () => setState(() => activeDate = date),
                child: Container(
                  width: 48,
                  height: 64,
                  decoration: BoxDecoration(
                    color: isActive ? PsyColors.psyGreen : Colors.transparent,
                    borderRadius: BorderRadius.circular(BorderRadiusValues.xl),
                    boxShadow: isActive ? PsyShadows.lg : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        day,
                        style: TextStyle(
                          fontSize: FontSizes.xs,
                          fontWeight: FontWeights.medium,
                          color: isActive ? Colors.white : PsyColors.psyGray,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        date,
                        style: TextStyle(
                          fontSize: FontSizes.xl,
                          fontWeight: FontWeights.bold,
                          color: isActive ? Colors.white : PsyColors.psyGray,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 24),
        // Clock Card
        Container(
          padding: const EdgeInsets.all(Spacing.lg),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, PsyColors.gray50.withOpacity(0.5)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(BorderRadiusValues.card),
            boxShadow: PsyShadows.soft,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: clockStatus == 'in' ? PsyColors.psyGreen : PsyColors.red500,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            clockStatus == 'in' ? 'CLOCKED IN' : 'CLOCKED OUT',
                            style: const TextStyle(
                              fontSize: FontSizes.sm,
                              fontWeight: FontWeights.bold,
                              color: PsyColors.psyText,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Shift: 09:00 - 18:00',
                        style: TextStyle(
                          fontSize: FontSizes.xs,
                          color: PsyColors.psyGray,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        formatTime(currentTime),
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      Text(
                        DateFormat('EEEE, MMM d').format(currentTime),
                        style: const TextStyle(
                          fontSize: FontSizes.xs,
                          color: PsyColors.psyGray,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: PsyButton(
                      text: 'Clock In',
                      onPressed: clockStatus == 'out' ? () => initiateClockAction('in') : null,
                      enabled: clockStatus == 'out',
                      icon: const Icon(PsyIcons.scanFace, size: 16, color: Colors.white),
                      height: 44,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: PsyButton(
                      text: 'Clock Out',
                      variant: ButtonVariant.danger,
                      onPressed: clockStatus == 'in' ? () => initiateClockAction('out') : null,
                      enabled: clockStatus == 'in',
                      icon: const Icon(PsyIcons.scanFace, size: 16, color: Colors.white),
                      height: 44,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (visitStatus == 'idle')
                TextButton(
                  onPressed: () => setState(() => view = TimeHRView.visitForm),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(PsyIcons.briefcase, size: 14, color: PsyColors.psyGray),
                      const SizedBox(width: 4),
                      const Text(
                        'Not in Office? Log Official Visit',
                        style: TextStyle(
                          fontSize: FontSizes.xs,
                          fontWeight: FontWeights.medium,
                          color: PsyColors.psyGray,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.all(Spacing.md),
                  decoration: BoxDecoration(
                    color: PsyColors.orange50,
                    borderRadius: BorderRadius.circular(BorderRadiusValues.xl),
                    border: Border.all(color: PsyColors.orange100),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: PsyColors.orange500,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'ON OFFICIAL VISIT',
                                style: TextStyle(
                                  fontSize: FontSizes.xs,
                                  fontWeight: FontWeights.bold,
                                  color: Color(0xFF9A3412),
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                          const Icon(PsyIcons.timer, size: 14, color: PsyColors.orange400),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        activeVisit?['client'] ?? '',
                        style: const TextStyle(
                          fontSize: FontSizes.sm,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(PsyIcons.mapPin, size: 10, color: PsyColors.psyGray),
                          const SizedBox(width: 4),
                          Text(
                            activeVisit?['location'] ?? '',
                            style: const TextStyle(
                              fontSize: FontSizes.xs,
                              color: PsyColors.psyGray,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Started: ${activeVisit?['startTime'] != null ? formatTime(activeVisit!['startTime']) : '--:--'}',
                        style: const TextStyle(
                          fontSize: FontSizes.xs,
                          color: PsyColors.orange600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      PsyButton(
                        text: 'End Visit (Check Out)',
                        variant: ButtonVariant.secondary,
                        onPressed: handleEndVisit,
                        isLoading: isSaving,
                        width: double.infinity,
                        height: 40,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Timesheet Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Text(
                  'Timesheet',
                  style: TextStyle(
                    fontSize: FontSizes.xl,
                    fontWeight: FontWeights.bold,
                    color: PsyColors.psyText,
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedEntry = null;
                      isEditorOpen = true;
                    });
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: PsyColors.psyGreen,
                      shape: BoxShape.circle,
                      boxShadow: PsyShadows.psyGreenShadow,
                    ),
                    child: const Icon(PsyIcons.plus, size: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () => setState(() => view = TimeHRView.attendanceHistory),
              child: Row(
                children: [
                  const Text(
                    'View History',
                    style: TextStyle(
                      fontSize: FontSizes.xs,
                      fontWeight: FontWeights.bold,
                      color: PsyColors.psyGreen,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(PsyIcons.chevronRight, size: 14, color: PsyColors.psyGreen),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Timesheet Entries
        (timesheetDataMap[activeDate] ?? []).isEmpty
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text(
                    'No entries for this date.',
                    style: TextStyle(
                      fontSize: FontSizes.sm,
                      color: PsyColors.psyGray,
                    ),
                  ),
                ),
              )
            : Column(
                children: (timesheetDataMap[activeDate] ?? []).map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedEntry = entry;
                          isEditorOpen = true;
                        });
                      },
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
                            Container(
                              width: 4,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                color: PsyColors.psyGreen,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        entry['client'],
                                        style: const TextStyle(
                                          fontSize: FontSizes.base,
                                          fontWeight: FontWeights.bold,
                                          color: PsyColors.psyText,
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: PsyColors.psyGreen.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          entry['duration'],
                                          style: const TextStyle(
                                            fontSize: FontSizes.xs,
                                            fontWeight: FontWeights.bold,
                                            color: PsyColors.psyGreen,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    entry['task'],
                                    style: const TextStyle(
                                      fontSize: FontSizes.xs,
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
                  );
                }).toList(),
              ),
      ],
    );
  }

  Widget _buildTimeOffTab() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: PsyCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Annual Leave',
                      style: TextStyle(
                        fontSize: FontSizes.xs,
                        fontWeight: FontWeights.bold,
                        color: PsyColors.blue600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '12',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeights.bold,
                        color: PsyColors.psyText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Days Remaining',
                      style: TextStyle(
                        fontSize: FontSizes.xs,
                        color: PsyColors.psyGray,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: PsyCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sick Leave',
                      style: TextStyle(
                        fontSize: FontSizes.xs,
                        fontWeight: FontWeights.bold,
                        color: PsyColors.orange600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '3',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeights.bold,
                        color: PsyColors.psyText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Total Taken (YTD)',
                      style: TextStyle(
                        fontSize: FontSizes.xs,
                        color: PsyColors.psyGray,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'My Requests',
              style: TextStyle(
                fontSize: FontSizes.xl,
                fontWeight: FontWeights.bold,
                color: PsyColors.psyText,
              ),
            ),
            PsyButton(
              text: 'New Request',
              onPressed: () => setState(() => view = TimeHRView.leaveForm),
              height: 32,
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...leaveHistory.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: PsyCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            item['type'],
                            style: const TextStyle(
                              fontSize: FontSizes.base,
                              fontWeight: FontWeights.bold,
                              color: PsyColors.psyText,
                            ),
                          ),
                          const SizedBox(width: 8),
                          PsyBadge(status: item['status'] == 'pending' ? BadgeStatus.pending : BadgeStatus.approved),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(PsyIcons.calendar, size: 12, color: PsyColors.psyGray),
                          const SizedBox(width: 4),
                          Text(
                            item['dates'],
                            style: const TextStyle(
                              fontSize: FontSizes.xs,
                              color: PsyColors.psyGray,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    item['days'],
                    style: const TextStyle(
                      fontSize: FontSizes.sm,
                      fontWeight: FontWeights.bold,
                      color: PsyColors.psyText,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildLeaveForm() {
    return PsyPage(
      child: Column(
        children: [
          PsyHeader(
            leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
            onLeftClick: () => setState(() => view = TimeHRView.attendance),
            title: 'Request Leave',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Spacing.md),
              child: PsyCard(
                child: Column(
                  children: [
                    PsySelect(
                      label: 'Leave Type *',
                      value: leaveForm['type'],
                      options: [
                        SelectOption(value: 'annual', label: 'Annual Leave'),
                        SelectOption(value: 'sick', label: 'Sick Leave'),
                      ],
                      onChanged: (val) => setState(() => leaveForm['type'] = val),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: PsyInput(
                            label: 'Start Date *',
                            value: leaveForm['startDate'],
                            onChanged: (val) => setState(() => leaveForm['startDate'] = val),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: PsyInput(
                            label: 'End Date *',
                            value: leaveForm['endDate'],
                            onChanged: (val) => setState(() => leaveForm['endDate'] = val),
                          ),
                        ),
                      ],
                    ),
                    PsyTextArea(
                      label: 'Reason *',
                      value: leaveForm['reason'],
                      onChanged: (val) => setState(() => leaveForm['reason'] = val),
                      placeholder: 'Reason...',
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Spacing.md),
            child: PsyButton(
              text: 'Submit Request',
              onPressed: handleSubmitLeave,
              isLoading: isSaving,
              width: double.infinity,
            ),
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

  Widget _buildVisitForm() {
    return PsyPage(
      child: Column(
        children: [
          PsyHeader(
            leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
            onLeftClick: () => setState(() => view = TimeHRView.attendance),
            title: 'Official Visit',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Spacing.md),
              child: PsyCard(
                child: Column(
                  children: [
                    PsyInput(
                      label: 'Client / Destination *',
                      placeholder: 'e.g. PT Sinar Jaya',
                      value: visitForm['client'],
                      onChanged: (val) => setState(() => visitForm['client'] = val),
                    ),
                    PsyInput(
                      label: 'Location *',
                      placeholder: 'e.g. Menara Sudirman Lt 15',
                      value: visitForm['location'],
                      onChanged: (val) => setState(() => visitForm['location'] = val),
                      rightElement: const Icon(PsyIcons.mapPin, size: 16, color: PsyColors.psyGray),
                    ),
                    PsyInput(
                      label: 'Date & Time',
                      value: visitForm['date'],
                      onChanged: (val) => setState(() => visitForm['date'] = val),
                    ),
                    PsyTextArea(
                      label: 'Purpose of Visit',
                      value: visitForm['purpose'],
                      onChanged: (val) => setState(() => visitForm['purpose'] = val),
                      placeholder: 'Meeting regarding...',
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: PsyColors.gray50,
                        borderRadius: BorderRadius.circular(BorderRadiusValues.xl),
                        border: Border.all(
                          color: PsyColors.gray200,
                          width: 2,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Column(
                        children: [
                          const Icon(PsyIcons.upload, size: 24, color: PsyColors.psyGray),
                          const SizedBox(height: 8),
                          const Text(
                            'Upload Selfie / Location Photo',
                            style: TextStyle(
                              fontSize: FontSizes.sm,
                              fontWeight: FontWeights.medium,
                              color: PsyColors.psyText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Spacing.md),
            child: PsyButton(
              text: 'Check In Visit',
              onPressed: handleSubmitVisit,
              isLoading: isSaving,
              width: double.infinity,
            ),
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

  Widget _buildAttendanceHistory() {
    return PsyPage(
      child: Column(
        children: [
          PsyHeader(
            leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
            onLeftClick: () => setState(() => view = TimeHRView.attendance),
            title: 'Attendance Log',
            subtitle: 'October 2023',
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(Spacing.md),
              children: attendanceHistory.map((log) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: PsyCard(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              log['date'],
                              style: const TextStyle(
                                fontSize: FontSizes.base,
                                fontWeight: FontWeights.bold,
                                color: PsyColors.psyText,
                              ),
                            ),
                            const SizedBox(height: 4),
                            RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  fontSize: FontSizes.xs,
                                  color: PsyColors.psyGray,
                                ),
                                children: [
                                  const TextSpan(text: 'In: '),
                                  TextSpan(
                                    text: log['in'],
                                    style: const TextStyle(
                                      fontWeight: FontWeights.medium,
                                      color: PsyColors.psyText,
                                    ),
                                  ),
                                  const TextSpan(text: ' • Out: '),
                                  TextSpan(
                                    text: log['out'],
                                    style: const TextStyle(
                                      fontWeight: FontWeights.medium,
                                      color: PsyColors.psyText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              log['total'],
                              style: const TextStyle(
                                fontSize: FontSizes.base,
                                fontWeight: FontWeights.bold,
                                color: PsyColors.psyGreen,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: log['status'] == 'Late'
                                    ? PsyColors.red100
                                    : log['status'] == 'Absent'
                                        ? PsyColors.gray100
                                        : PsyColors.green100,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                log['status'],
                                style: TextStyle(
                                  fontSize: FontSizes.xs,
                                  fontWeight: FontWeights.bold,
                                  color: log['status'] == 'Late'
                                      ? PsyColors.red600
                                      : log['status'] == 'Absent'
                                          ? PsyColors.gray500
                                          : PsyColors.green600,
                                ),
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
    );
  }

  Widget _buildBiometricOverlay() {
    return Container(
      color: Colors.black,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              pendingClockAction == 'in' ? 'Clock In Verification' : 'Clock Out Verification',
              style: const TextStyle(
                fontSize: FontSizes.xxl,
                fontWeight: FontWeights.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Please align your face within the frame',
              style: TextStyle(
                fontSize: FontSizes.sm,
                color: Color(0xFF9CA3AF),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: 288,
              height: 384,
              decoration: BoxDecoration(
                color: PsyColors.gray900,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: PsyColors.psyGreen, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: PsyColors.psyGreen.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: isCameraLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: PsyColors.psyGreen,
                      ),
                    )
                  : _cameraController != null && _cameraController!.value.isInitialized
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: CameraPreview(_cameraController!),
                        )
                      : const SizedBox(),
            ),
            const SizedBox(height: 32),
            PsyButton(
              text: 'Capture & ${pendingClockAction == 'in' ? 'Clock In' : 'Clock Out'}',
              onPressed: handleCaptureAndClock,
              isLoading: isSaving,
              width: 300,
              height: 56,
              icon: const Icon(PsyIcons.camera, size: 20, color: Colors.white),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: cancelClockAction,
              child: const Text(
                'Cancel',
                style: TextStyle(
                  fontSize: FontSizes.sm,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimesheetEditor() {
    return PsyBottomSheet(
      isOpen: isEditorOpen,
      onClose: () => setState(() => isEditorOpen = false),
      title: selectedEntry != null ? 'Edit Timesheet' : 'New Entry',
      child: Column(
        children: [
          PsyInput(
            label: 'Client Name',
            value: selectedEntry?['client'] ?? '',
            onChanged: (val) {
              if (selectedEntry != null) {
                setState(() => selectedEntry!['client'] = val);
              }
            },
            placeholder: 'Client Name',
          ),
          PsyInput(
            label: 'Task',
            value: selectedEntry?['task'] ?? '',
            onChanged: (val) {
              if (selectedEntry != null) {
                setState(() => selectedEntry!['task'] = val);
              }
            },
            placeholder: 'Task Description',
          ),
          PsyInput(
            label: 'Duration (Hours)',
            value: selectedEntry?['duration']?.toString().split('h')[0] ?? '',
            onChanged: (val) {
              if (selectedEntry != null) {
                setState(() => selectedEntry!['duration'] = val);
              }
            },
            keyboardType: TextInputType.number,
            placeholder: '0.0',
          ),
          PsyButton(
            text: 'Save',
            onPressed: handleSaveTimesheet,
            isLoading: isSaving,
            width: double.infinity,
          ),
        ],
      ),
    );
  }

  Widget _buildShiftInfoSheet() {
    return PsyBottomSheet(
      isOpen: isShiftInfoOpen,
      onClose: () => setState(() => isShiftInfoOpen = false),
      title: 'My Schedule',
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(Spacing.md),
            decoration: BoxDecoration(
              color: PsyColors.blue50,
              borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: PsyColors.blue100,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(PsyIcons.sun, size: 20, color: PsyColors.blue600),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Regular Shift',
                        style: TextStyle(
                          fontSize: FontSizes.sm,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        '09:00 - 18:00 • Mon, Tue, Wed, Thu, Fri',
                        style: TextStyle(
                          fontSize: FontSizes.xs,
                          color: PsyColors.psyGray,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const PsyBadge(status: BadgeStatus.pending),
                          const SizedBox(width: 8),
                          const Text(
                            'Fixed Schedule',
                            style: TextStyle(
                              fontSize: FontSizes.xs,
                              color: PsyColors.blue600,
                              fontWeight: FontWeights.medium,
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
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(Spacing.md),
            decoration: BoxDecoration(
              border: Border.all(color: PsyColors.gray100),
              borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(PsyIcons.coffee, size: 18, color: PsyColors.orange500),
                    const SizedBox(width: 12),
                    const Text(
                      'Lunch Break',
                      style: TextStyle(
                        fontSize: FontSizes.sm,
                        fontWeight: FontWeights.medium,
                        color: PsyColors.psyText,
                      ),
                    ),
                  ],
                ),
                const Text(
                  '12:00 - 13:00',
                  style: TextStyle(
                    fontSize: FontSizes.sm,
                    fontWeight: FontWeights.bold,
                    color: PsyColors.psyText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(Spacing.md),
            decoration: BoxDecoration(
              border: Border.all(color: PsyColors.gray100),
              borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(PsyIcons.info, size: 18, color: PsyColors.purple600),
                    const SizedBox(width: 12),
                    const Text(
                      'Overtime Policy',
                      style: TextStyle(
                        fontSize: FontSizes.sm,
                        fontWeight: FontWeights.medium,
                        color: PsyColors.psyText,
                      ),
                    ),
                  ],
                ),
                const Text(
                  'Approval Required',
                  style: TextStyle(
                    fontSize: FontSizes.xs,
                    fontWeight: FontWeights.medium,
                    color: PsyColors.psyGray,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          PsyButton(
            text: 'Close',
            variant: ButtonVariant.secondary,
            onPressed: () => setState(() => isShiftInfoOpen = false),
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}

