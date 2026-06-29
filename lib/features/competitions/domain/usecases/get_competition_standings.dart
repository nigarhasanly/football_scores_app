import '../repositories/competitions_repository.dart';

class GetCompetitionStandings {
  final CompetitionsRepository repository;

  GetCompetitionStandings(this.repository);

  Future<Map<String, dynamic>> call(String competitionCode) {
    return repository.getCompetitionStandings(competitionCode);
  }
}
