import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:dio/dio.dart';
import '../../domain/usecases/get_team_detail.dart';

abstract class TeamDetailState extends Equatable {
  const TeamDetailState();

  @override
  List<Object> get props => [];
}

class TeamDetailInitial extends TeamDetailState {}

class TeamDetailLoading extends TeamDetailState {}

class TeamDetailLoaded extends TeamDetailState {
  final Map<String, dynamic> teamData;
  final List<dynamic> pastMatches;
  final List<dynamic> futureMatches;

  const TeamDetailLoaded(this.teamData, this.pastMatches, this.futureMatches);

  @override
  List<Object> get props => [teamData, pastMatches, futureMatches];
}

class TeamDetailError extends TeamDetailState {
  final String message;

  const TeamDetailError(this.message);

  @override
  List<Object> get props => [message];
}

class TeamDetailCubit extends Cubit<TeamDetailState> {
  final GetTeamDetail getTeamDetail;

  TeamDetailCubit(this.getTeamDetail) : super(TeamDetailInitial());

  @override
  void emit(TeamDetailState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> fetchTeamDetail(int teamId) async {
    emit(TeamDetailLoading());
    try {
      final data = await getTeamDetail(teamId);

      emit(TeamDetailLoaded(
        data['team'],
        data['pastMatches'],
        data['futureMatches'],
      ));
    } on DioException catch (e) {
      if (e.response?.statusCode == 403) {
        emit(const TeamDetailError('This team is restricted in the free tier.'));
      } else {
        emit(TeamDetailError('Network error: ${e.message}'));
      }
    } catch (e) {
      emit(TeamDetailError('An unexpected error occurred: $e'));
    }
  }
}
