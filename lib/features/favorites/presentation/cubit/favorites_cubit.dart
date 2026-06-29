import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/usecases/get_favorites.dart';
import '../../domain/usecases/toggle_favorite.dart';

abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object> get props => [];
}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<Map<String, dynamic>> favoriteTeams;

  const FavoritesLoaded(this.favoriteTeams);

  @override
  List<Object> get props => [favoriteTeams];
}

class FavoritesCubit extends Cubit<FavoritesState> {
  final GetFavorites getFavorites;
  final ToggleFavorite toggleFavoriteUseCase;

  FavoritesCubit({
    required this.getFavorites,
    required this.toggleFavoriteUseCase,
  }) : super(FavoritesInitial()) {
    _loadFavorites();
  }

  void _loadFavorites() async {
    final typedList = await getFavorites();
    emit(FavoritesLoaded(typedList));
  }

  void toggleFavoriteTeam(int teamId, String teamName, String crest) async {
    final updatedList = await toggleFavoriteUseCase(teamId, teamName, crest);
    emit(FavoritesLoaded(updatedList));
  }

  bool isFavoriteTeam(int teamId) {
    if (state is FavoritesLoaded) {
      return (state as FavoritesLoaded).favoriteTeams.any((t) => t['id'] == teamId);
    }
    return false;
  }
}
