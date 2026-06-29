import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:dio/dio.dart';
import '../../domain/usecases/get_match_detail.dart';

abstract class MatchDetailState extends Equatable {
  const MatchDetailState();

  @override
  List<Object> get props => [];
}

class MatchDetailInitial extends MatchDetailState {}

class MatchDetailLoading extends MatchDetailState {}

class MatchDetailLoaded extends MatchDetailState {
  final Map<String, dynamic> matchData;

  const MatchDetailLoaded(this.matchData);

  @override
  List<Object> get props => [matchData];
}

class MatchDetailError extends MatchDetailState {
  final String message;

  const MatchDetailError(this.message);

  @override
  List<Object> get props => [message];
}

class MatchDetailCubit extends Cubit<MatchDetailState> {
  final GetMatchDetail getMatchDetail;

  MatchDetailCubit(this.getMatchDetail) : super(MatchDetailInitial());

  @override
  void emit(MatchDetailState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> fetchMatchDetail(int matchId) async {
    emit(MatchDetailLoading());
    try {
      final data = await getMatchDetail(matchId);
      emit(MatchDetailLoaded(data));
    } on DioException catch (e) {
      emit(MatchDetailError('Network error: ${e.message}'));
    } catch (e) {
      emit(MatchDetailError('An unexpected error occurred: $e'));
    }
  }
}
