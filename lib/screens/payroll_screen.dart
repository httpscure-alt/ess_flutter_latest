import 'package:flutter/material.dart';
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

class PayrollScreen extends StatefulWidget {
  final String? initialTab;

  const PayrollScreen({
    super.key,
    this.initialTab,
  });

  @override
  State<PayrollScreen> createState() => _PayrollScreenState();
}

class _PayrollScreenState extends State<PayrollScreen> {
  PayrollView view = PayrollView.list;
  String activeTab = 'payslips';

  // Forms
  Map<String, dynamic> claimForm = {
    'type': 'transport',
    'date': '',
    'amount': '',
    'description': '',
    'attachment': null,
  };

  Map<String, dynamic> medicalForm = {
    'type': 'outpatient',
    'date': '',
    'amount': '',
    'provider': '',
    'diagnosis': '',
  };

  Map<String, dynamic> loanForm = {
    'type': 'cash',
    'amount': '',
    'tenure': '12',
    'reason': '',
  };

  bool isSubmitting = false;
  bool toastVisible = false;
  ToastType toastType = ToastType.success;
  String toastMessage = '';
  String? toastActionLabel;
  VoidCallback? toastOnAction;
  bool showReports = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialTab != null) {
      activeTab = widget.initialTab == 'reimburse' ? 'claims' : widget.initialTab!;
    }
  }

  void showToast(ToastType type, String message, [String? actionLabel, VoidCallback? onAction]) {
    setState(() {
      toastVisible = true;
      toastType = type;
      toastMessage = message;
      toastActionLabel = actionLabel;
      toastOnAction = onAction;
    });
    Future.delayed(Duration(seconds: actionLabel != null ? 6 : 3), () {
      if (mounted) setState(() => toastVisible = false);
    });
  }

  void handleOpenReimburseForm() {
    setState(() {
      claimForm = {'type': 'transport', 'date': '', 'amount': '', 'description': '', 'attachment': null};
      view = PayrollView.reimbursementForm;
    });
  }

  void handleOpenMedicalForm() {
    setState(() {
      medicalForm = {'type': 'outpatient', 'date': '', 'amount': '', 'provider': '', 'diagnosis': ''};
      view = PayrollView.medicalForm;
    });
  }

  void handleOpenLoanForm() {
    setState(() {
      loanForm = {'type': 'cash', 'amount': '', 'tenure': '12', 'reason': ''};
      view = PayrollView.loanForm;
    });
  }

  void handleSubmitClaim() {
    if (claimForm['date'] == null || claimForm['date']!.isEmpty ||
        claimForm['amount'] == null || claimForm['amount']!.isEmpty ||
        claimForm['description'] == null || claimForm['description']!.isEmpty) {
      showToast(ToastType.error, 'Please fill in all fields.');
      return;
    }
    setState(() => isSubmitting = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          isSubmitting = false;
          view = PayrollView.list;
          activeTab = 'claims';
        });
        showToast(ToastType.success, 'Expense claim submitted for approval.');
      }
    });
  }

  void handleSubmitMedical() {
    if (medicalForm['date'] == null || medicalForm['date']!.isEmpty ||
        medicalForm['amount'] == null || medicalForm['amount']!.isEmpty ||
        medicalForm['diagnosis'] == null || medicalForm['diagnosis']!.isEmpty) {
      showToast(ToastType.error, 'Please fill in Date, Amount and Diagnosis.');
      return;
    }
    setState(() => isSubmitting = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          isSubmitting = false;
          view = PayrollView.list;
          activeTab = 'medical';
        });
        showToast(ToastType.success, 'Medical claim submitted successfully!');
      }
    });
  }

  void handleSubmitLoan() {
    if (loanForm['amount'] == null || loanForm['amount']!.isEmpty ||
        loanForm['reason'] == null || loanForm['reason']!.isEmpty) {
      showToast(ToastType.error, 'Please enter amount and reason.');
      return;
    }
    setState(() => isSubmitting = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          isSubmitting = false;
          view = PayrollView.list;
          activeTab = 'loans';
        });
        showToast(ToastType.success, 'Loan application submitted!');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (view == PayrollView.list) {
      return _buildListView();
    } else if (view == PayrollView.medicalForm) {
      return _buildMedicalForm();
    } else if (view == PayrollView.loanForm) {
      return _buildLoanForm();
    } else {
      return _buildReimbursementForm();
    }
  }

  Widget _buildListView() {
    final loanAmount = double.tryParse(loanForm['amount'] ?? '0') ?? 0;
    final interestRate = 0.05;
    final months = int.tryParse(loanForm['tenure'] ?? '12') ?? 12;
    final monthlyInstallment = (loanAmount + (loanAmount * interestRate)) / months;

    return PsyPage(
      child: Stack(
        children: [
          Column(
            children: [
              PsyHeader(
                title: 'My Finance',
                rightIcon: const Icon(PsyIcons.fileText, size: 20, color: PsyColors.psyGray),
                onRightClick: () => setState(() => showReports = true),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Spacing.xs),
                child: PsySegmentedControl(
                  value: activeTab,
                  onChange: (val) => setState(() => activeTab = val),
                  options: [
                    SegmentedOption(value: 'payslips', label: 'Payslips'),
                    SegmentedOption(value: 'medical', label: 'Medical'),
                    SegmentedOption(value: 'claims', label: 'Claims'),
                    SegmentedOption(value: 'loans', label: 'Loans'),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(Spacing.md),
                  child: _buildTabContent(monthlyInstallment),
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
              actionLabel: toastActionLabel,
              onAction: toastOnAction,
            ),
          if (showReports) _buildReportsSheet(),
        ],
      ),
    );
  }

  Widget _buildTabContent(double monthlyInstallment) {
    if (activeTab == 'payslips') {
      return Column(
        children: List.generate(3, (i) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: PsyCard(
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: PsyColors.blue50,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'OCT',
                        style: TextStyle(
                          fontSize: FontSizes.xs,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.blue600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'October 2023',
                          style: TextStyle(
                            fontSize: FontSizes.base,
                            fontWeight: FontWeights.bold,
                            color: PsyColors.psyText,
                          ),
                        ),
                        const SizedBox(height: 2),
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: FontSizes.xs,
                              color: PsyColors.psyGray,
                            ),
                            children: [
                              TextSpan(text: 'Net Pay: '),
                              TextSpan(
                                text: 'Rp12.500.000',
                                style: TextStyle(
                                  fontWeight: FontWeights.semibold,
                                  color: PsyColors.psyGreen,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(PsyIcons.download, size: 20, color: PsyColors.psyGray),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          );
        }),
      );
    } else if (activeTab == 'medical') {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.all(Spacing.lg),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [PsyColors.blue500, PsyColors.blue600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
              boxShadow: [
                BoxShadow(
                  color: PsyColors.blue500.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Annual Limit 2023',
                  style: TextStyle(
                    fontSize: FontSizes.xs,
                    fontWeight: FontWeights.medium,
                    color: Color(0xFFDBEAFE),
                  ),
                ),
                const SizedBox(height: 8),
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'Rp 8.500.000',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeights.bold,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(
                        text: ' / 15jt',
                        style: TextStyle(
                          fontSize: FontSizes.base,
                          fontWeight: FontWeights.normal,
                          color: Color(0xFFDBEAFE),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: FractionallySizedBox(
                    widthFactor: 0.65,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Used: 65%',
                      style: TextStyle(
                        fontSize: FontSizes.xs,
                        color: Color(0xFFDBEAFE),
                      ),
                    ),
                    Text(
                      'Reset: Jan 1',
                      style: TextStyle(
                        fontSize: FontSizes.xs,
                        color: Color(0xFFDBEAFE),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          PsyButton(
            text: 'Submit Medical Claim',
            onPressed: handleOpenMedicalForm,
            icon: const Icon(PsyIcons.heartPulse, size: 18, color: Colors.white),
            width: double.infinity,
          ),
          const SizedBox(height: 16),
          const Text(
            'Recent History',
            style: TextStyle(
              fontSize: FontSizes.xs,
              fontWeight: FontWeights.bold,
              color: PsyColors.psyGray,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          PsyCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'General Checkup',
                      style: TextStyle(
                        fontSize: FontSizes.base,
                        fontWeight: FontWeights.bold,
                        color: PsyColors.psyText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      '12 Oct 2023',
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
                    const Text(
                      'Rp 450.000',
                      style: TextStyle(
                        fontSize: FontSizes.base,
                        fontWeight: FontWeights.bold,
                        color: PsyColors.psyText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: PsyColors.green100,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'APPROVED',
                        style: TextStyle(
                          fontSize: FontSizes.xs,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.green600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    } else if (activeTab == 'claims') {
      return Column(
        children: [
          PsyButton(
            text: 'New Expense Request',
            onPressed: handleOpenReimburseForm,
            icon: const Icon(PsyIcons.plus, size: 18, color: Colors.white),
            width: double.infinity,
          ),
          const SizedBox(height: 16),
          const Text(
            'Claim History',
            style: TextStyle(
              fontSize: FontSizes.xs,
              fontWeight: FontWeights.bold,
              color: PsyColors.psyGray,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          PsyCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Transport',
                      style: TextStyle(
                        fontSize: FontSizes.base,
                        fontWeight: FontWeights.bold,
                        color: PsyColors.psyText,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: PsyColors.orange100,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'PENDING',
                        style: TextStyle(
                          fontSize: FontSizes.xs,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.orange600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Rp 450.000',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeights.bold,
                    color: PsyColors.psyText,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Submitted: 20 Oct 2023',
                  style: TextStyle(
                    fontSize: FontSizes.xs,
                    color: PsyColors.psyGray,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    } else {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.all(Spacing.lg),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF111827), Color(0xFF1F2937)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(BorderRadiusValues.xxl),
              boxShadow: PsyShadows.xl,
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
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(PsyIcons.landmark, size: 20, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Active Loan',
                          style: TextStyle(
                            fontSize: FontSizes.xl,
                            fontWeight: FontWeights.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: PsyColors.green500.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'ONGOING',
                        style: TextStyle(
                          fontSize: FontSizes.xs,
                          fontWeight: FontWeights.bold,
                          color: Color(0xFF86EFAC),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Emergency Cash',
                          style: TextStyle(
                            fontSize: FontSizes.xl,
                            fontWeight: FontWeights.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Rp 1.500.000 / month',
                          style: TextStyle(
                            fontSize: FontSizes.sm,
                            color: Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                    const Text(
                      '4/12 Months',
                      style: TextStyle(
                        fontSize: FontSizes.xs,
                        fontWeight: FontWeights.medium,
                        color: Color(0xFFD1D5DB),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: FractionallySizedBox(
                    widthFactor: 0.33,
                    child: Container(
                      decoration: BoxDecoration(
                        color: PsyColors.psyGreen,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          PsyButton(
            text: 'Apply New Loan',
            onPressed: handleOpenLoanForm,
            icon: const Icon(PsyIcons.plus, size: 18, color: Colors.white),
            width: double.infinity,
          ),
          const SizedBox(height: 24),
          const Text(
            'History',
            style: TextStyle(
              fontSize: FontSizes.xs,
              fontWeight: FontWeights.bold,
              color: PsyColors.psyGray,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Opacity(
            opacity: 0.7,
            child: PsyCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Housing Downpayment',
                        style: TextStyle(
                          fontSize: FontSizes.base,
                          fontWeight: FontWeights.bold,
                          color: PsyColors.psyText,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: PsyColors.gray100,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'PAID OFF',
                          style: TextStyle(
                            fontSize: FontSizes.xs,
                            fontWeight: FontWeights.bold,
                            color: PsyColors.gray600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Rp 25.000.000 • 24 Months',
                    style: TextStyle(
                      fontSize: FontSizes.sm,
                      color: PsyColors.psyGray,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Completed: Dec 2022',
                    style: TextStyle(
                      fontSize: FontSizes.xs,
                      color: PsyColors.gray400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }
  }

  Widget _buildReimbursementForm() {
    return PsyPage(
      child: Column(
        children: [
          PsyHeader(
            leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
            onLeftClick: () => setState(() => view = PayrollView.list),
            title: 'New Expense Claim',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Spacing.md),
              child: Column(
                children: [
                  PsyCard(
                    child: Column(
                      children: [
                        PsySelect(
                          label: 'Claim Category',
                          value: claimForm['type'],
                          options: [
                            SelectOption(value: 'transport', label: 'Transportation (Taxi/Grab)'),
                            SelectOption(value: 'meal', label: 'Client Meal / Entertainment'),
                            SelectOption(value: 'supplies', label: 'Office Supplies'),
                            SelectOption(value: 'other', label: 'Other Expenses'),
                          ],
                          onChanged: (val) => setState(() => claimForm['type'] = val),
                        ),
                        PsyInput(
                          label: 'Date',
                          value: claimForm['date'],
                          onChanged: (val) => setState(() => claimForm['date'] = val),
                        ),
                        PsyInput(
                          label: 'Amount (Rp)',
                          value: claimForm['amount'],
                          onChanged: (val) => setState(() => claimForm['amount'] = val),
                          keyboardType: TextInputType.number,
                        ),
                        PsyTextArea(
                          label: 'Description',
                          value: claimForm['description'],
                          onChanged: (val) => setState(() => claimForm['description'] = val),
                          placeholder: 'Explain the expense...',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (claimForm['attachment'] != null)
                    PsyCard(
                      child: Row(
                        children: [
                          const Icon(PsyIcons.checkCircle, size: 24, color: PsyColors.psyGreen),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Receipt Attached',
                                  style: TextStyle(
                                    fontSize: FontSizes.sm,
                                    fontWeight: FontWeights.bold,
                                    color: PsyColors.psyText,
                                  ),
                                ),
                                Text(
                                  claimForm['attachment'],
                                  style: const TextStyle(
                                    fontSize: FontSizes.xs,
                                    color: PsyColors.psyGray,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(PsyIcons.trash, size: 16, color: PsyColors.gray400),
                            onPressed: () {
                              final prev = claimForm['attachment'];
                              setState(() => claimForm['attachment'] = null);
                              showToast(ToastType.info, 'Receipt removed.', 'Undo', () {
                                setState(() => claimForm['attachment'] = prev);
                                setState(() => toastVisible = false);
                              });
                            },
                          ),
                        ],
                      ),
                    )
                  else
                    PsyCard(
                      onTap: () {
                        setState(() => claimForm['attachment'] = 'receipt_2024.jpg');
                        showToast(ToastType.success, 'Receipt attached successfully.');
                      },
                      child: Column(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: PsyShadows.soft,
                            ),
                            child: const Icon(PsyIcons.camera, size: 24, color: PsyColors.psyGray),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Upload Receipt',
                            style: TextStyle(
                              fontSize: FontSizes.sm,
                              fontWeight: FontWeights.medium,
                              color: PsyColors.psyGray,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'JPG, PNG or PDF (Max 5MB)',
                            style: TextStyle(
                              fontSize: FontSizes.xs,
                              color: PsyColors.gray400,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Spacing.md),
            child: PsyButton(
              text: 'Submit Request',
              onPressed: handleSubmitClaim,
              isLoading: isSubmitting,
              width: double.infinity,
            ),
          ),
          if (toastVisible)
            PsyToast(
              type: toastType,
              message: toastMessage,
              visible: toastVisible,
              onClose: () => setState(() => toastVisible = false),
              actionLabel: toastActionLabel,
              onAction: toastOnAction,
            ),
        ],
      ),
    );
  }

  Widget _buildMedicalForm() {
    return PsyPage(
      child: Column(
        children: [
          PsyHeader(
            leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
            onLeftClick: () => setState(() => view = PayrollView.list),
            title: 'New Medical Claim',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Spacing.md),
              child: PsyCard(
                child: Column(
                  children: [
                    PsySelect(
                      label: 'Benefit Type',
                      value: medicalForm['type'],
                      options: [
                        SelectOption(value: 'outpatient', label: 'Outpatient Care'),
                        SelectOption(value: 'inpatient', label: 'Inpatient Care'),
                        SelectOption(value: 'dental', label: 'Dental'),
                        SelectOption(value: 'optical', label: 'Optical (Glasses)'),
                      ],
                      onChanged: (val) => setState(() => medicalForm['type'] = val),
                    ),
                    PsyInput(
                      label: 'Date of Visit',
                      value: medicalForm['date'],
                      onChanged: (val) => setState(() => medicalForm['date'] = val),
                    ),
                    PsyInput(
                      label: 'Amount (Rp)',
                      value: medicalForm['amount'],
                      onChanged: (val) => setState(() => medicalForm['amount'] = val),
                      keyboardType: TextInputType.number,
                    ),
                    PsyInput(
                      label: 'Provider / Hospital',
                      placeholder: 'e.g. RS Siloam',
                      value: medicalForm['provider'],
                      onChanged: (val) => setState(() => medicalForm['provider'] = val),
                    ),
                    PsyInput(
                      label: 'Diagnosis',
                      placeholder: 'e.g. Fever',
                      value: medicalForm['diagnosis'],
                      onChanged: (val) => setState(() => medicalForm['diagnosis'] = val),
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
                          const Icon(PsyIcons.camera, size: 24, color: PsyColors.psyGreen),
                          const SizedBox(height: 8),
                          const Text(
                            'Upload Receipt',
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
              text: 'Submit Claim',
              onPressed: handleSubmitMedical,
              isLoading: isSubmitting,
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

  Widget _buildLoanForm() {
    final loanAmount = double.tryParse(loanForm['amount'] ?? '0') ?? 0;
    final interestRate = 0.05;
    final months = int.tryParse(loanForm['tenure'] ?? '12') ?? 12;
    final monthlyInstallment = loanAmount > 0
        ? (loanAmount + (loanAmount * interestRate)) / months
        : 0.0;

    return PsyPage(
      child: Column(
        children: [
          PsyHeader(
            leftIcon: const Icon(PsyIcons.chevronLeft, size: 24),
            onLeftClick: () => setState(() => view = PayrollView.list),
            title: 'Apply for Loan',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Spacing.md),
              child: Column(
                children: [
                  PsyCard(
                    child: Column(
                      children: [
                        PsySelect(
                          label: 'Loan Type',
                          value: loanForm['type'],
                          options: [
                            SelectOption(value: 'cash', label: 'Emergency Cash'),
                            SelectOption(value: 'house', label: 'Housing / Renovation'),
                            SelectOption(value: 'vehicle', label: 'Vehicle Purchase'),
                            SelectOption(value: 'education', label: 'Education'),
                          ],
                          onChanged: (val) => setState(() => loanForm['type'] = val),
                        ),
                        PsyInput(
                          label: 'Amount (Rp)',
                          placeholder: 'Max Rp 50.000.000',
                          value: loanForm['amount'],
                          onChanged: (val) => setState(() => loanForm['amount'] = val),
                          keyboardType: TextInputType.number,
                        ),
                        PsySelect(
                          label: 'Tenure (Months)',
                          value: loanForm['tenure'],
                          options: [
                            SelectOption(value: '3', label: '3 Months'),
                            SelectOption(value: '6', label: '6 Months'),
                            SelectOption(value: '12', label: '12 Months'),
                            SelectOption(value: '24', label: '24 Months'),
                          ],
                          onChanged: (val) => setState(() => loanForm['tenure'] = val),
                        ),
                        PsyTextArea(
                          label: 'Reason',
                          value: loanForm['reason'],
                          onChanged: (val) => setState(() => loanForm['reason'] = val),
                          placeholder: 'Purpose of loan...',
                        ),
                      ],
                    ),
                  ),
                  if (loanAmount > 0) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(Spacing.md),
                      decoration: BoxDecoration(
                        color: PsyColors.blue50,
                        borderRadius: BorderRadius.circular(BorderRadiusValues.xl),
                        border: Border.all(color: PsyColors.blue100),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(PsyIcons.calculator, size: 18, color: PsyColors.blue600),
                              const SizedBox(width: 8),
                              const Text(
                                'Installment Simulation',
                                style: TextStyle(
                                  fontSize: FontSizes.sm,
                                  fontWeight: FontWeights.bold,
                                  color: Color(0xFF1E40AF),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Principal',
                                style: TextStyle(
                                  fontSize: FontSizes.sm,
                                  color: PsyColors.blue600,
                                ),
                              ),
                              Text(
                                'Rp ${loanAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                                style: const TextStyle(
                                  fontSize: FontSizes.sm,
                                  fontWeight: FontWeights.medium,
                                ),
                              ),
                            ],
                          ),
                          const Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Interest (5%)',
                                style: TextStyle(
                                  fontSize: FontSizes.sm,
                                  color: PsyColors.blue600,
                                ),
                              ),
                              Text(
                                'Rp ${(loanAmount * interestRate).toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                                style: const TextStyle(
                                  fontSize: FontSizes.sm,
                                  fontWeight: FontWeights.medium,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Monthly Payment',
                                style: TextStyle(
                                  fontSize: FontSizes.base,
                                  fontWeight: FontWeights.bold,
                                  color: Color(0xFF1E40AF),
                                ),
                              ),
                              Text(
                                'Rp ${monthlyInstallment.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                                style: const TextStyle(
                                  fontSize: FontSizes.xl,
                                  fontWeight: FontWeights.bold,
                                  color: Color(0xFF1E3A8A),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            '*Estimation only. Final amount may vary.',
                            style: TextStyle(
                              fontSize: FontSizes.xs,
                              fontStyle: FontStyle.italic,
                              color: PsyColors.blue500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Spacing.md),
            child: PsyButton(
              text: 'Submit Application',
              onPressed: handleSubmitLoan,
              isLoading: isSubmitting,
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

  Widget _buildReportsSheet() {
    return PsyBottomSheet(
      isOpen: showReports,
      onClose: () => setState(() => showReports = false),
      title: 'Financial Tools',
      child: Column(
        children: [
          _buildReportItem(
            icon: PsyIcons.fileText,
            iconColor: PsyColors.orange600,
            iconBg: PsyColors.orange100,
            title: 'SPT PPh 21 (Tax)',
            subtitle: 'Annual tax return document',
            onTap: () {
              setState(() => showReports = false);
              showToast(ToastType.success, 'SPT PPh 21 downloaded successfully.');
            },
          ),
          const SizedBox(height: 8),
          _buildReportItem(
            icon: PsyIcons.fileText,
            iconColor: PsyColors.blue600,
            iconBg: PsyColors.blue100,
            title: 'Income Statement',
            subtitle: 'Consolidated yearly report for loans/visa',
            onTap: () {
              setState(() => showReports = false);
              showToast(ToastType.success, 'Consolidated Income Statement downloaded successfully.');
            },
          ),
          const SizedBox(height: 8),
          _buildReportItem(
            icon: PsyIcons.fileCheck,
            iconColor: PsyColors.purple600,
            iconBg: PsyColors.purple100,
            title: 'Employment Verification',
            subtitle: 'Letter of employment with salary proof',
            onTap: () {
              setState(() => showReports = false);
              showToast(ToastType.success, 'Employment Verification Letter downloaded successfully.');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildReportItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(Spacing.md),
        decoration: BoxDecoration(
          color: PsyColors.gray50,
          borderRadius: BorderRadius.circular(BorderRadiusValues.xl),
          border: Border.all(color: PsyColors.gray100),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 20, color: iconColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: FontSizes.sm,
                      fontWeight: FontWeights.bold,
                      color: PsyColors.psyText,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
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
    );
  }
}

