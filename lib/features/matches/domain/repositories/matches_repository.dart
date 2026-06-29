import '../entities/match_entity.dart';

abstract class MatchesRepository {
  Future<List<MatchEntity>> getMatches(String dateFrom, String dateTo);
  Future<Map<String, dynamic>> getMatchDetail(int matchId);
}
