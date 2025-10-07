import 'package:dio/dio.dart';
import 'package:ethub/data/model/region_state_school/region_model.dart';

class GetRegionsRepository {
  final Dio dio;

  GetRegionsRepository(this.dio);

  Future<List<Region>> getRegions() async {
    final response = await dio.get("/location/get-regions/");
    final List data = response.data;
    return data.map((e) => Region.fromJson(e)).toList();
  }
}