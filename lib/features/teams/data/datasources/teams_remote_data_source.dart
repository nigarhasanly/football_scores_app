import '../../../../core/network/api_client.dart';

abstract class TeamsRemoteDataSource {
  Future<Map<String, dynamic>> getTeamDetail(int teamId);
  Future<Map<String, dynamic>> getTeamMatches(int teamId, String status, int limit);
}

class TeamsRemoteDataSourceImpl implements TeamsRemoteDataSource {
  final ApiClient apiClient;

  TeamsRemoteDataSourceImpl(this.apiClient);

  @override
  Future<Map<String, dynamic>> getTeamDetail(int teamId) async {
    final response = await apiClient.get('/teams/$teamId');
    return response.data;
  }

  @override
  Future<Map<String, dynamic>> getTeamMatches(int teamId, String status, int limit) async {
    final response = await apiClient.get('/teams/$teamId/matches?status=$status&limit=$limit');
    return response.data;
  }
}
