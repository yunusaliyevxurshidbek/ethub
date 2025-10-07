import '../../model/payment/payment_history_model.dart';

final List<PaymentInfoModel> fakePayments = [
  PaymentInfoModel(
    id: 1,
    userId: 101,
    userFullName: "Xurshidbek Yunusaliyev",
    transId: "TRN100234876",
    amount: 150000,
    createdDatetime: DateTime.now().subtract(const Duration(hours: 2)), // 2 soat oldin
    status: "Completed",
  ),
  PaymentInfoModel(
    id: 2,
    userId: 102,
    userFullName: "Xurshidbek Yunusaliyev",
    transId: "TRN100234875",
    amount: 25000,
    createdDatetime: DateTime.now().subtract(const Duration(days: 1)), // 1 kun oldin
    status: "Failed",
  ),
  PaymentInfoModel(
    id: 3,
    userId: 103,
    userFullName: "Xurshidbek Yunusaliyev",
    transId: "TRN100234874",
    amount: 500000,
    createdDatetime: DateTime.now().subtract(const Duration(days: 2, hours: 5)), // 2 kun 5 soat oldin
    status: "Completed",
  ),
  PaymentInfoModel(
    id: 4,
    userId: 104,
    userFullName: "Xurshidbek Yunusaliyev",
    transId: "TRN100234873",
    amount: 75000,
    createdDatetime: DateTime.now().subtract(const Duration(days: 4)), // 4 kun oldin
    status: "Prepared", // Boshqa status turi
  ),
  PaymentInfoModel(
    id: 5,
    userId: 105,
    userFullName: "Xurshidbek Yunusaliyev",
    transId: "TRN100234872",
    amount: 1200000,
    createdDatetime: DateTime.now().subtract(const Duration(days: 10)), // 10 kun oldin
    status: "Completed",
  ),
];