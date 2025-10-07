import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/data/model/wallet_user_model.dart';

class WalletRepository {
  final ApiService apiService = ApiService();

  Future<WalletHistory> getWalletHistory({
    required int cursor,
    required int limit,
    String? fromDateTime,
    String? toDateTime,
    String? name,
  }) async {
    final userId = MySharedPreferences.getUserId();

    final response = await apiService.dio.get(
      "/payment/user-wallet-history/",
      queryParameters: {
        "user_id": userId,
        "cursor": cursor,
        "limit": limit,
        if (fromDateTime != null) "from_datetime": fromDateTime,
        if (toDateTime != null) "to_datetime": toDateTime,
        if (name != null) "name": name,
      },
    );
    LogService.i("WalletHistory response: ${response.data}");

    return WalletHistory.fromJson(response.data);
  }
}