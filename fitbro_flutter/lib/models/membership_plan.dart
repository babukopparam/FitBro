class MembershipPlan {
  final String id;
  final String name;
  final String planType; // 'Regular' or 'Offer'
  final double price;
  final String duration; // e.g. '30 days', '1 Month'
  final int durationMonths;
  final String description;
  final bool isActive;

  MembershipPlan({
    required this.id,
    required this.name,
    this.planType = 'Regular',
    required this.price,
    required this.duration,
    this.durationMonths = 1,
    this.description = '',
    this.isActive = true,
  });

  MembershipPlan copyWith({
    String? id,
    String? name,
    String? planType,
    double? price,
    String? duration,
    int? durationMonths,
    String? description,
    bool? isActive,
  }) {
    return MembershipPlan(
      id: id ?? this.id,
      name: name ?? this.name,
      planType: planType ?? this.planType,
      price: price ?? this.price,
      duration: duration ?? this.duration,
      durationMonths: durationMonths ?? this.durationMonths,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }
}
