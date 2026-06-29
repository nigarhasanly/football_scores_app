import '../../domain/entities/match_entity.dart';
import '../../domain/repositories/matches_repository.dart';
import '../datasources/matches_remote_data_source.dart';

class MatchesRepositoryImpl implements MatchesRepository {
  final MatchesRemoteDataSource remoteDataSource;

  MatchesRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<MatchEntity>> getMatches(String dateFrom, String dateTo) async {
    final data = await remoteDataSource.getMatches(dateFrom, dateTo);
    final List<dynamic> matchesJson = data['matches'] ?? [];
    
    return matchesJson.map((json) {
      return MatchEntity(
        id: json['id'],
        status: json['status'] ?? 'UNKNOWN',
        homeTeamId: json['homeTeam']['id'] ?? 0,
        homeTeamName: json['homeTeam']['name'] ?? 'Unknown',
        homeTeamCrest: json['homeTeam']['crest'] ?? '',
        awayTeamId: json['awayTeam']['id'] ?? 0,
        awayTeamName: json['awayTeam']['name'] ?? 'Unknown',
        awayTeamCrest: json['awayTeam']['crest'] ?? '',
        homeScore: json['score']?['fullTime']?['home'],
        awayScore: json['score']?['fullTime']?['away'],
        utcDate: DateTime.parse(json['utcDate']),
      );
    }).toList();
  }

  @override
  Future<Map<String, dynamic>> getMatchDetail(int matchId) async {
    return await remoteDataSource.getMatchDetail(matchId);
  }
}
