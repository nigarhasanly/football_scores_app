import '../repositories/favorites_repository.dart';

class GetFavorites {
  final FavoritesRepository repository;

  GetFavorites(this.repository);

  Future<List<Map<String, dynamic>>> call() async {
    return await repository.getFavorites();
  }
}
