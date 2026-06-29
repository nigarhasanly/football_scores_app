import '../../../../core/network/api_client.dart';

abstract class MatchesRemoteDataSource {
  Future<Map<String, dynamic>> getMatches(String dateFrom, String dateTo);
  Future<Map<String, dynamic>> getMatchDetail(int matchId);
}

class MatchesRemoteDataSourceImpl implements MatchesRemoteDataSource {
  final ApiClient apiClient;

  MatchesRemoteDataSourceImpl(this.apiClient);

  @override
  Future<Map<String, dynamic>> getMatches(String dateFrom, String dateTo) async {
    final response = await apiClient.get('/matches', queryParameters: {
      'dateFrom': dateFrom,
      'dateTo': dateTo,
    });
    return response.data;
  }

  @override
  Future<Map<String, dynamic>> getMatchDetail(int matchId) async {
    final response = await apiClient.get('/matches/$matchId');
    return response.data;
  }
}
