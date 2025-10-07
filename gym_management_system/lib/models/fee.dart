
class Fee {
  final int? id;
  final int memberId;
  final String paymentStatus;
  final String dueDate;
  final String paymentHistory;

  Fee({
    this.id,
    required this.memberId,
    required this.paymentStatus,
    required this.dueDate,
    required this.paymentHistory,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'memberId': memberId,
      'paymentStatus': paymentStatus,
      'dueDate': dueDate,
      'paymentHistory': paymentHistory,
    };
  }
}
