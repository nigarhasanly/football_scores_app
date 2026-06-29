import '../repositories/competitions_repository.dart';
import '../entities/competition_entity.dart';

class GetCompetitions {
  final CompetitionsRepository repository;

  GetCompetitions(this.repository);

  Future<List<CompetitionEntity>> call() {
    return repository.getCompetitions();
  }
}
