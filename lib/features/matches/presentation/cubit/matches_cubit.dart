import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:dio/dio.dart';
import '../../domain/usecases/get_matches.dart';
import '../../domain/entities/match_entity.dart';

part 'matches_state.dart';

class MatchesCubit extends Cubit<MatchesState> {
  final GetMatches getMatches;

  MatchesCubit(this.getMatches) : super(MatchesInitial());

  @override
  void emit(MatchesState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> fetchMatches(DateTime date) async {
    emit(MatchesLoading());
    try {
      final dateString = date.toIso8601String().split('T')[0];
      final matches = await getMatches(dateString, dateString);

      emit(MatchesLoaded(matches));
    } on DioException catch (e) {
      if (e.response?.statusCode == 400 || e.response?.statusCode == 403) {
        emit(const MatchesError('API Key is missing or invalid. Please add your actual API Key to the .env file.'));
      } else {
        emit(MatchesError('Network error: ${e.message}'));
      }
    } catch (e) {
      emit(MatchesError('An unexpected error occurred: $e'));
    }
  }
}
