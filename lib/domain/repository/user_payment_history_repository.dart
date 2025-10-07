import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/data/model/payment/payment_history_model.dart';

class UserPaymentHistoryRepository {
  final ApiService apiService = ApiService();

  Future<PaymentHistoryParameterModel> getPaymentHistory({
    required int cursor,
    required int limit,
    String? fromDate,
    String? toDate,
    String? name,
}) async {
    final userId = MySharedPreferences.getUserId();
    
    final response = await apiService.dio.get(
      "/payment/user-payment-history/",
      queryParameters: {
        "user_id": userId,
        "cursor": cursor,
        "limit": limit,
        if (fromDate != null) "from_date": fromDate,
        if (toDate != null) "to_date": toDate,
        if (name != null) "name": name,
      }
    );

    LogService.i("Payment history response: ${response.data}");

    return PaymentHistoryParameterModel.fromJson(response.data);
  }
}