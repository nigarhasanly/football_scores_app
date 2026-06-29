import '../../domain/entities/competition_entity.dart';
import '../../domain/repositories/competitions_repository.dart';
import '../datasources/competitions_remote_data_source.dart';

class CompetitionsRepositoryImpl implements CompetitionsRepository {
  final CompetitionsRemoteDataSource remoteDataSource;

  CompetitionsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<CompetitionEntity>> getCompetitions() async {
    final data = await remoteDataSource.getCompetitions();
    final List<dynamic> competitionsJson = data['competitions'] ?? [];
    
    return competitionsJson.map((json) {
      return CompetitionEntity(
        id: json['id'],
        name: json['name'] ?? 'Unknown',
        code: json['code'] ?? '',
        type: json['type'] ?? '',
        emblem: json['emblem'] ?? '',
      );
    }).toList();
  }

  @override
  Future<Map<String, dynamic>> getCompetitionStandings(String competitionCode) async {
    return await remoteDataSource.getCompetitionStandings(competitionCode);
  }
}
