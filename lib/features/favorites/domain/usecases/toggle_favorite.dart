import '../repositories/favorites_repository.dart';

class ToggleFavorite {
  final FavoritesRepository repository;

  ToggleFavorite(this.repository);

  Future<List<Map<String, dynamic>>> call(int teamId, String teamName, String crest) async {
    final currentFavorites = await repository.getFavorites();
    
    final existingIndex = currentFavorites.indexWhere((t) => t['id'] == teamId);
    if (existingIndex >= 0) {
      currentFavorites.removeAt(existingIndex);
    } else {
      currentFavorites.add({
        'id': teamId,
        'name': teamName,
        'crest': crest,
      });
    }

    await repository.saveFavorites(currentFavorites);
    return currentFavorites;
  }
}
