/// Enum matching React Tab enum
enum Tab {
  home,
  payroll,
  timeHr,
  profile,
  approvals,
}

/// Enum matching React PayrollView enum
enum PayrollView {
  list,
  reimbursementForm,
  loanForm,
  medicalForm,
}

/// Enum matching React TimeHRView enum
enum TimeHRView {
  attendance,
  attendanceHistory,
  leaveForm,
  visitForm,
  timesheetEdit,
}

/// Payslip model matching React interface
class Payslip {
  final String id;
  final String month;
  final int year;
  final String amount;
  final PayslipStatus status;

  Payslip({
    required this.id,
    required this.month,
    required this.year,
    required this.amount,
    required this.status,
  });
}

enum PayslipStatus {
  paid,
  pending,
}

/// AttendanceEntry model matching React interface
class AttendanceEntry {
  final String id;
  final String day;
  final String date;
  final String checkIn;
  final String checkOut;
  final String duration;
  final AttendanceStatus status;

  AttendanceEntry({
    required this.id,
    required this.day,
    required this.date,
    required this.checkIn,
    required this.checkOut,
    required this.duration,
    required this.status,
  });
}

enum AttendanceStatus {
  present,
  late,
  absent,
}

/// Badge status enum
enum BadgeStatus {
  pending,
  approved,
  rejected,
  paid,
  verified,
  active,
  inactive,
  missing,
}

