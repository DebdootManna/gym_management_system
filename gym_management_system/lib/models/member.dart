
class Member {
  final int? id;
  final String name;
  final String contact;
  final String membershipPlan;
  final String attendance;

  Member({
    this.id,
    required this.name,
    required this.contact,
    required this.membershipPlan,
    required this.attendance,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'contact': contact,
      'membershipPlan': membershipPlan,
      'attendance': attendance,
    };
  }
}
