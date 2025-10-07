class PaymentInfoModel {
  final int id;
  final int userId;
  final String userFullName;
  final String transId;
  final int amount;
  final DateTime createdDatetime;
  final String status;

  PaymentInfoModel({
    required this.id,
    required this.userId,
    required this.userFullName,
    required this.transId,
    required this.amount,
    required this.createdDatetime,
    required this.status,
  });

  factory PaymentInfoModel.fromJson(Map<String, dynamic> json) {
    return PaymentInfoModel(
      id: json["id"] ?? 0,
      userId: json["user_id"] ?? 0,
      userFullName: json["user_full_name"] ?? "",
      transId: json["trans_id"] ?? "",
      amount: json["amount"] ?? 0,
      createdDatetime: DateTime.parse(json["created_datetime"]),
      status: json["status"] ?? "",
    );
  }
}

class PaymentHistoryParameterModel {
  final List<PaymentInfoModel> payments;
  final String totalPreparedAmount;
  final String totalFailedAmount;
  final String totalCompletedAmount;
  final String totalAmount;
  final int nextCursor;
  final int limit;
  final bool hasNext;
  final int totalCount;

  PaymentHistoryParameterModel({
    required this.payments,
    required this.totalPreparedAmount,
    required this.totalFailedAmount,
    required this.totalCompletedAmount,
    required this.totalAmount,
    required this.nextCursor,
    required this.limit,
    required this.hasNext,
    required this.totalCount,
  });

  factory PaymentHistoryParameterModel.fromJson(Map<String, dynamic> json) {
    return PaymentHistoryParameterModel(
      payments: (json["payments"] as List)
          .map((e) => PaymentInfoModel.fromJson(e))
          .toList(),
      totalPreparedAmount: json["total_prepared_amount"] ?? "",
      totalFailedAmount: json["total_failed_amount"] ?? "",
      totalCompletedAmount: json["total_completed_amount"] ?? "",
      totalAmount: json["total_amount"] ?? "",
      nextCursor: json["next_cursor"] ?? 0,
      limit: json["limit"] ?? 0,
      hasNext: json["has_next"] ?? false,
      totalCount: json["total_count"] ?? 0,
    );
  }
}
