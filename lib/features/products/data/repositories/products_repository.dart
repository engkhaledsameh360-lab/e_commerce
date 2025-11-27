import '../datasources/products_remote_data_source.dart';
import '../models/product_model.dart';

abstract class ProductsRepository {
  Future<List<ProductModel>> getProductsByCategory(String category);
}

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource remoteDataSource;

  ProductsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      return await remoteDataSource.getProductsByCategory(category);
    } catch (e) {
      rethrow;
    }
  }
}
