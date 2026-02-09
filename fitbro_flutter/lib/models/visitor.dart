class Visitor {
  final String id;
  final String name;
  final String gender;
  final String mobile;
  final String email;
  final DateTime visitingDate;
  final String? referBy;
  final String? membershipPlan;

  Visitor({
    required this.id,
    required this.name,
    required this.gender,
    required this.mobile,
    required this.email,
    required this.visitingDate,
    this.referBy,
    this.membershipPlan,
  });
}

class FollowUp {
  final String id;
  final String visitorId;
  final DateTime date;
  final String note;
  final String status;

  FollowUp({
    required this.id,
    required this.visitorId,
    required this.date,
    required this.note,
    required this.status,
  });
}
