import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../network/api_client.dart';

import '../../features/matches/data/datasources/matches_remote_data_source.dart';
import '../../features/matches/domain/repositories/matches_repository.dart';
import '../../features/matches/data/repositories/matches_repository_impl.dart';
import '../../features/matches/domain/usecases/get_matches.dart';
import '../../features/matches/domain/usecases/get_match_detail.dart';
import '../../features/matches/presentation/cubit/matches_cubit.dart';
import '../../features/matches/presentation/cubit/match_detail_cubit.dart';

import '../../features/competitions/data/datasources/competitions_remote_data_source.dart';
import '../../features/competitions/domain/repositories/competitions_repository.dart';
import '../../features/competitions/data/repositories/competitions_repository_impl.dart';
import '../../features/competitions/domain/usecases/get_competitions.dart';
import '../../features/competitions/domain/usecases/get_competition_standings.dart';
import '../../features/competitions/presentation/cubit/competitions_cubit.dart';
import '../../features/competitions/presentation/cubit/competition_detail_cubit.dart';

import '../../features/teams/data/datasources/teams_remote_data_source.dart';
import '../../features/teams/domain/repositories/teams_repository.dart';
import '../../features/teams/data/repositories/teams_repository_impl.dart';
import '../../features/teams/domain/usecases/get_team_detail.dart';
import '../../features/teams/presentation/cubit/team_detail_cubit.dart';

import '../../features/favorites/data/datasources/favorites_local_data_source.dart';
import '../../features/favorites/domain/repositories/favorites_repository.dart';
import '../../features/favorites/data/repositories/favorites_repository_impl.dart';
import '../../features/favorites/domain/usecases/get_favorites.dart';
import '../../features/favorites/domain/usecases/toggle_favorite.dart';
import '../../features/favorites/presentation/cubit/favorites_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await Hive.initFlutter();
  final apiCacheBox = await Hive.openBox('api_cache');
  final favoritesBox = await Hive.openBox('favorites_box');

  sl.registerLazySingleton(() => ApiClient(cacheBox: apiCacheBox));

  sl.registerLazySingleton<MatchesRemoteDataSource>(() => MatchesRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<MatchesRepository>(() => MatchesRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetMatches(sl()));
  sl.registerLazySingleton(() => GetMatchDetail(sl()));
  sl.registerFactory(() => MatchesCubit(sl()));
  sl.registerFactory(() => MatchDetailCubit(sl()));

  sl.registerLazySingleton<CompetitionsRemoteDataSource>(() => CompetitionsRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<CompetitionsRepository>(() => CompetitionsRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetCompetitions(sl()));
  sl.registerLazySingleton(() => GetCompetitionStandings(sl()));
  sl.registerFactory(() => CompetitionsCubit(sl()));
  sl.registerFactory(() => CompetitionDetailCubit(sl()));

  sl.registerLazySingleton<TeamsRemoteDataSource>(() => TeamsRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<TeamsRepository>(() => TeamsRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetTeamDetail(sl()));
  sl.registerFactory(() => TeamDetailCubit(sl()));

  sl.registerLazySingleton<FavoritesLocalDataSource>(() => FavoritesLocalDataSourceImpl(favoritesBox));
  sl.registerLazySingleton<FavoritesRepository>(() => FavoritesRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetFavorites(sl()));
  sl.registerLazySingleton(() => ToggleFavorite(sl()));
  sl.registerLazySingleton(() => FavoritesCubit(getFavorites: sl(), toggleFavoriteUseCase: sl()));
}
