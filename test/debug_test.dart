import 'package:flutter_test/flutter_test.dart';
import 'package:football_scores/features/matches/presentation/cubit/matches_cubit.dart';
import 'package:football_scores/features/matches/domain/usecases/get_matches.dart';
import 'package:football_scores/features/matches/data/repositories/matches_repository_impl.dart';
import 'package:football_scores/features/matches/data/datasources/matches_remote_data_source.dart';
import 'package:football_scores/core/network/api_client.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() {
  test('fetch matches', () async {
    await dotenv.load(fileName: ".env");
    Hive.init('test_hive');
    final box = await Hive.openBox('api_cache');
    final apiClient = ApiClient(cacheBox: box);
    final remoteDataSource = MatchesRemoteDataSourceImpl(apiClient);
    final repository = MatchesRepositoryImpl(remoteDataSource);
    final getMatches = GetMatches(repository);
    final cubit = MatchesCubit(getMatches);
    
    await cubit.fetchMatches(DateTime.now());
  });
}
