import 'package:equatable/equatable.dart';

class WalletUserModel extends Equatable {
  final int id;
  final String phoneNumber;
  final String fullName;
  final String wallet;

  const WalletUserModel({
    required this.id,
    required this.phoneNumber,
    required this.fullName,
    required this.wallet,
  });

  factory WalletUserModel.fromJson(Map<String, dynamic> json) {
    return WalletUserModel(
      id: (json['id'] as int?) ?? 0,
      phoneNumber: (json['phone_number'] as String?) ?? '',
      fullName: (json['full_name'] as String?) ?? '',
      wallet: (json['wallet'] as String?) ?? '',
    );
  }

  @override
  List<Object?> get props => [id, phoneNumber, fullName, wallet];
}

class WalletTotals extends Equatable {
  final String income;
  final String expense;
  final String net;

  const WalletTotals({
    required this.income,
    required this.expense,
    required this.net,
  });

  factory WalletTotals.fromJson(Map<String, dynamic> json) {
    return WalletTotals(
      income: (json['income'] as String?) ?? '0',
      expense: (json['expense'] as String?) ?? '0',
      net: (json['net'] as String?) ?? '0',
    );
  }

  @override
  List<Object?> get props => [income, expense, net];
}

class WalletItem extends Equatable {
  final int id;
  final String amount;
  final String transactionType;
  final String description;
  final String balanceAfter;
  final DateTime createdDatetime;
  final WalletUserModel user;

  const WalletItem({
    required this.id,
    required this.amount,
    required this.transactionType,
    required this.description,
    required this.balanceAfter,
    required this.createdDatetime,
    required this.user,
  });

  factory WalletItem.fromJson(Map<String, dynamic> json) {
    return WalletItem(
      id: (json['id'] as int?) ?? 0,
      amount: (json['amount'] as String?) ?? '0',
      transactionType: (json['transaction_type'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      balanceAfter: (json['balance_after'] as String?) ?? '0',
      createdDatetime: json['created_datetime'] != null
          ? DateTime.parse(json['created_datetime'])
          : DateTime.now(),
      user: WalletUserModel.fromJson((json['user'] as Map<String, dynamic>?) ?? {}),
    );
  }

  @override
  List<Object?> get props => [id, amount, transactionType, description, balanceAfter, createdDatetime, user];
}

class WalletHistory extends Equatable {
  final WalletUserModel user;
  final List<WalletItem> items;
  final WalletTotals totals;
  final int nextCursor;
  final int limit;
  final bool hasNext;
  final int totalCount;

  const WalletHistory({
    required this.user,
    required this.items,
    required this.totals,
    required this.nextCursor,
    required this.limit,
    required this.hasNext,
    required this.totalCount,
  });

  factory WalletHistory.fromJson(Map<String, dynamic> json) {
    return WalletHistory(
      user: WalletUserModel.fromJson((json['user'] as Map<String, dynamic>?) ?? {}),
      items: ((json['items'] as List<dynamic>?) ?? [])
          .map((e) => WalletItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totals: WalletTotals.fromJson((json['totals'] as Map<String, dynamic>?) ?? {}),
      nextCursor: json['next_cursor'] == null ? 0 : (json['next_cursor'] as int? ?? 0),
      limit: (json['limit'] as int?) ?? 0,
      hasNext: (json['has_next'] as bool?) ?? false,
      totalCount: (json['total_count'] as int?) ?? 0,
    );
  }

  @override
  List<Object?> get props => [user, items, totals, nextCursor, limit, hasNext, totalCount];
}

