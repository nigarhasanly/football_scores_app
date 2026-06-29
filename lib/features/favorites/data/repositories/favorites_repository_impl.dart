import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_local_data_source.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepositoryImpl(this.localDataSource);

  @override
  Future<List<Map<String, dynamic>>> getFavorites() async {
    return await localDataSource.getFavorites();
  }

  @override
  Future<void> saveFavorites(List<Map<String, dynamic>> favorites) async {
    await localDataSource.saveFavorites(favorites);
  }
}
