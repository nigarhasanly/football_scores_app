import 'package:equatable/equatable.dart';
import '../../domain/entities/competition_entity.dart';

abstract class CompetitionsState extends Equatable {
  const CompetitionsState();

  @override
  List<Object> get props => [];
}

class CompetitionsInitial extends CompetitionsState {}

class CompetitionsLoading extends CompetitionsState {}

class CompetitionsLoaded extends CompetitionsState {
  final List<CompetitionEntity> competitions;

  const CompetitionsLoaded(this.competitions);

  @override
  List<Object> get props => [competitions];
}

class CompetitionsError extends CompetitionsState {
  final String message;

  const CompetitionsError(this.message);

  @override
  List<Object> get props => [message];
}
