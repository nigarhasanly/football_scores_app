abstract class FavoritesRepository {
  Future<List<Map<String, dynamic>>> getFavorites();
  Future<void> saveFavorites(List<Map<String, dynamic>> favorites);
}
