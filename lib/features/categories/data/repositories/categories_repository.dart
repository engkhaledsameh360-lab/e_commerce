import '../datasources/categories_remote_data_source.dart';

abstract class CategoriesRepository {
  Future<List<String>> getCategories();
}

class CategoriesRepositoryImpl implements CategoriesRepository {
  final CategoriesRemoteDataSource remoteDataSource;

  CategoriesRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<String>> getCategories() async {
    try {
      return await remoteDataSource.getCategories();
    } catch (e) {
      rethrow;
    }
  }
}
