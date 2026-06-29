import 'package:hive/hive.dart';

abstract class FavoritesLocalDataSource {
  Future<List<Map<String, dynamic>>> getFavorites();
  Future<void> saveFavorites(List<Map<String, dynamic>> favorites);
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  final Box favoritesBox;
  final String _teamsKey = 'favoriteTeams';

  FavoritesLocalDataSourceImpl(this.favoritesBox);

  @override
  Future<List<Map<String, dynamic>>> getFavorites() async {
    final teamsList = favoritesBox.get(_teamsKey, defaultValue: <dynamic>[]) as List;
    List<Map<String, dynamic>> typedList = [];
    
    for (var e in teamsList) {
      if (e is Map) {
        typedList.add(Map<String, dynamic>.from(e));
      } else if (e is int) {
        typedList.add({'id': e, 'name': 'Team $e', 'crest': ''});
      }
    }
    return typedList;
  }

  @override
  Future<void> saveFavorites(List<Map<String, dynamic>> favorites) async {
    await favoritesBox.put(_teamsKey, favorites);
  }
}
