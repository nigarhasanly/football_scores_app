import '../repositories/teams_repository.dart';

class GetTeamDetail {
  final TeamsRepository repository;

  GetTeamDetail(this.repository);

  Future<Map<String, dynamic>> call(int teamId) async {
    final responses = await Future.wait([
      repository.getTeamDetail(teamId),
      repository.getTeamMatches(teamId, 'FINISHED', 5),
      repository.getTeamMatches(teamId, 'SCHEDULED', 5),
    ]);

    return {
      'team': responses[0],
      'pastMatches': responses[1]['matches'] ?? [],
      'futureMatches': responses[2]['matches'] ?? [],
    };
  }
}
