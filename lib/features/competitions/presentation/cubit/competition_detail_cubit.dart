import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:dio/dio.dart';
import '../../domain/usecases/get_competition_standings.dart';

abstract class CompetitionDetailState extends Equatable {
  const CompetitionDetailState();

  @override
  List<Object> get props => [];
}

class CompetitionDetailInitial extends CompetitionDetailState {}

class CompetitionDetailLoading extends CompetitionDetailState {}

class CompetitionDetailLoaded extends CompetitionDetailState {
  final Map<String, dynamic> standingsData;

  const CompetitionDetailLoaded(this.standingsData);

  @override
  List<Object> get props => [standingsData];
}

class CompetitionDetailError extends CompetitionDetailState {
  final String message;

  const CompetitionDetailError(this.message);

  @override
  List<Object> get props => [message];
}

class CompetitionDetailCubit extends Cubit<CompetitionDetailState> {
  final GetCompetitionStandings getCompetitionStandings;

  CompetitionDetailCubit(this.getCompetitionStandings) : super(CompetitionDetailInitial());

  @override
  void emit(CompetitionDetailState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> fetchStandings(String competitionCode) async {
    emit(CompetitionDetailLoading());
    try {
      final data = await getCompetitionStandings(competitionCode);
      emit(CompetitionDetailLoaded(data));
    } on DioException catch (e) {
      if (e.response?.statusCode == 403) {
        emit(const CompetitionDetailError('This competition is restricted in the free tier of the API.'));
      } else {
        emit(CompetitionDetailError('Network error: ${e.message}'));
      }
    } catch (e) {
      emit(CompetitionDetailError('An unexpected error occurred: $e'));
    }
  }
}
