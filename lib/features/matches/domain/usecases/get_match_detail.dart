import '../repositories/matches_repository.dart';

class GetMatchDetail {
  final MatchesRepository repository;

  GetMatchDetail(this.repository);

  Future<Map<String, dynamic>> call(int matchId) {
    return repository.getMatchDetail(matchId);
  }
}
