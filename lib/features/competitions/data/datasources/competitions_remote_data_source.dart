import '../../../../core/network/api_client.dart';

abstract class CompetitionsRemoteDataSource {
  Future<Map<String, dynamic>> getCompetitions();
  Future<Map<String, dynamic>> getCompetitionStandings(String competitionCode);
}

class CompetitionsRemoteDataSourceImpl implements CompetitionsRemoteDataSource {
  final ApiClient apiClient;

  CompetitionsRemoteDataSourceImpl(this.apiClient);

  @override
  Future<Map<String, dynamic>> getCompetitions() async {
    final response = await apiClient.get('/competitions');
    return response.data;
  }

  @override
  Future<Map<String, dynamic>> getCompetitionStandings(String competitionCode) async {
    final response = await apiClient.get('/competitions/$competitionCode/standings');
    return response.data;
  }
}
