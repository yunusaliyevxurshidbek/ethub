import 'package:ethub/core/services/api_service.dart';

class PaymentRepository {
  final ApiService apiService = ApiService();

  Future<String> fillWallet(int userId, String amount) async {
    try {
      final response = await apiService.dio.post(
        "/payment/fill-wallet/",
        data: {
          "user_id": userId,
          "amount": amount,
        },
        );
      if (response.statusCode == 200) {
        return response.data["payment_url"];
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch(e) {
      rethrow;
    }
  }
}