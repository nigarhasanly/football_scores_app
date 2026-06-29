import '../../domain/repositories/teams_repository.dart';
import '../datasources/teams_remote_data_source.dart';

class TeamsRepositoryImpl implements TeamsRepository {
  final TeamsRemoteDataSource remoteDataSource;

  TeamsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Map<String, dynamic>> getTeamDetail(int teamId) async {
    return await remoteDataSource.getTeamDetail(teamId);
  }

  @override
  Future<Map<String, dynamic>> getTeamMatches(int teamId, String status, int limit) async {
    return await remoteDataSource.getTeamMatches(teamId, status, limit);
  }
}
