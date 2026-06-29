import '../repositories/matches_repository.dart';
import '../entities/match_entity.dart';

class GetMatches {
  final MatchesRepository repository;

  GetMatches(this.repository);

  Future<List<MatchEntity>> call(String dateFrom, String dateTo) {
    return repository.getMatches(dateFrom, dateTo);
  }
}
