abstract class TeamsRepository {
  Future<Map<String, dynamic>> getTeamDetail(int teamId);
  Future<Map<String, dynamic>> getTeamMatches(int teamId, String status, int limit);
}
