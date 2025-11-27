import 'package:dio/dio.dart';
import '../../../../core/api/api_constants.dart';
import '../models/product_model.dart';

abstract class ProductsRemoteDataSource {
  Future<List<ProductModel>> getProductsByCategory(String category);
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final Dio dio;

  ProductsRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    final response =
        await dio.get(ApiConstants.productsByCategory(category));

    if (response.statusCode == 200) {
      final data = response.data;
      final productsJson = data['products'] as List<dynamic>;
      return productsJson
          .map((json) => ProductModel.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
