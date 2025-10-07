import 'package:dio/dio.dart';
import 'package:ethub/data/model/region_state_school/district_model.dart';

class GetDistrictRepository {
  final Dio dio;
  GetDistrictRepository(this.dio);

  Future<List<DistrictModel>> getDistricts(int regionId, {int? cursor, int limit = 50}) async {
    final res = await dio.get(
      '/location/get-districts/',
      queryParameters: {
        'region_id': regionId,
        if (cursor != null) 'cursor': cursor,
        'limit': limit,
      },
    );

    final data = res.data;
    final List list = data is List ? data : (data['results'] as List? ?? []);
    return list.map((e) => DistrictModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
