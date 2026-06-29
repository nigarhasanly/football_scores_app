import '../entities/competition_entity.dart';

abstract class CompetitionsRepository {
  Future<List<CompetitionEntity>> getCompetitions();
  Future<Map<String, dynamic>> getCompetitionStandings(String competitionCode);
}
