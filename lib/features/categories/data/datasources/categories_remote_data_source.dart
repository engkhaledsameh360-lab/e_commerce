import 'package:dio/dio.dart';
import '../../../../core/api/api_constants.dart';

abstract class CategoriesRemoteDataSource {
  Future<List<String>> getCategories();
}

class CategoriesRemoteDataSourceImpl implements CategoriesRemoteDataSource {
  final Dio dio;

  CategoriesRemoteDataSourceImpl(this.dio);

  @override
  Future<List<String>> getCategories() async {
    final response = await dio.get(ApiConstants.categories);

    if (response.statusCode == 200) {
      final data = response.data;
      return List<String>.from(data);
    } else {
      throw Exception('Failed to load categories');
    }
  }
}
