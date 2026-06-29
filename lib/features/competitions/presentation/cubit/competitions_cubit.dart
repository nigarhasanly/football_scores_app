import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'competitions_state.dart';
import '../../domain/usecases/get_competitions.dart';

class CompetitionsCubit extends Cubit<CompetitionsState> {
  final GetCompetitions getCompetitions;

  CompetitionsCubit(this.getCompetitions) : super(CompetitionsInitial());

  @override
  void emit(CompetitionsState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> fetchCompetitions() async {
    emit(CompetitionsLoading());
    try {
      final competitions = await getCompetitions();
      emit(CompetitionsLoaded(competitions));
    } on DioException catch (e) {
      if (e.response?.statusCode == 400 || e.response?.statusCode == 403) {
        emit(const CompetitionsError('API Key is invalid or rate limit exceeded.'));
      } else {
        emit(CompetitionsError('Network error: ${e.message}'));
      }
    } catch (e) {
      emit(CompetitionsError('An unexpected error occurred: $e'));
    }
  }
}
