import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/match_detail_cubit.dart';
import '../../../../features/favorites/presentation/cubit/favorites_cubit.dart';
import '../../../../core/utils/injection_container.dart';
import '../../../../core/utils/team_logo.dart';
import 'package:intl/intl.dart';

class MatchDetailScreen extends StatelessWidget {
  final int matchId;

  const MatchDetailScreen({super.key, required this.matchId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MatchDetailCubit>()..fetchMatchDetail(matchId),
      child: const MatchDetailScreenView(),
    );
  }
}

class MatchDetailScreenView extends StatelessWidget {
  const MatchDetailScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Detail'),
      ),
      body: BlocBuilder<MatchDetailCubit, MatchDetailState>(
        builder: (context, state) {
          if (state is MatchDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MatchDetailError) {
            return Center(child: Text(state.message, style: TextStyle(color: Theme.of(context).colorScheme.error)));
          } else if (state is MatchDetailLoaded) {
            final data = state.matchData;
            final homeTeam = data['homeTeam']['name'] ?? 'Unknown';
            final awayTeam = data['awayTeam']['name'] ?? 'Unknown';
            final homeScore = data['score']?['fullTime']?['home'] ?? '-';
            final awayScore = data['score']?['fullTime']?['away'] ?? '-';
            final status = data['status'];
            final date = DateTime.parse(data['utcDate']).toLocal();
            final competition = data['competition']?['name'] ?? 'Unknown Competition';
            final matchday = data['matchday'] ?? '-';
            
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(competition, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Theme.of(context).colorScheme.primary)),
                  const SizedBox(height: 8),
                  Text('Matchday $matchday', style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            TeamLogo(url: data['homeTeam']['crest'] ?? '', width: 80, height: 80),
                            const SizedBox(height: 8),
                            Text(
                              homeTeam,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            IconButton(
                              icon: BlocBuilder<FavoritesCubit, FavoritesState>(
                                builder: (context, favState) {
                                  final isFav = context.read<FavoritesCubit>().isFavoriteTeam(data['homeTeam']['id']);
                                  return Icon(isFav ? Icons.star : Icons.star_border, color: isFav ? Colors.yellow : Colors.grey);
                                },
                              ),
                              onPressed: () {
                                context.read<FavoritesCubit>().toggleFavoriteTeam(data['homeTeam']['id'], data['homeTeam']['name'] ?? 'Unknown', data['homeTeam']['crest'] ?? '');
                              },
                            )
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.5)),
                        ),
                        child: Text(
                          '$homeScore - $awayScore',
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Theme.of(context).colorScheme.primary),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            TeamLogo(url: data['awayTeam']['crest'] ?? '', width: 80, height: 80),
                            const SizedBox(height: 8),
                            Text(
                              awayTeam,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            IconButton(
                              icon: BlocBuilder<FavoritesCubit, FavoritesState>(
                                builder: (context, favState) {
                                  final isFav = context.read<FavoritesCubit>().isFavoriteTeam(data['awayTeam']['id']);
                                  return Icon(isFav ? Icons.star : Icons.star_border, color: isFav ? Colors.yellow : Colors.grey);
                                },
                              ),
                              onPressed: () {
                                context.read<FavoritesCubit>().toggleFavoriteTeam(data['awayTeam']['id'], data['awayTeam']['name'] ?? 'Unknown', data['awayTeam']['crest'] ?? '');
                              },
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    status == 'FINISHED' ? 'Full Time' : (status == 'IN_PLAY' || status == 'PAUSED' ? 'Live' : DateFormat('dd MMM yyyy, HH:mm').format(date)),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: status == 'IN_PLAY' ? Theme.of(context).colorScheme.error : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Divider(),
                  const SizedBox(height: 16),
                  if (data['referees'] != null && (data['referees'] as List).isNotEmpty) ...[
                    Text('Referees', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    ...(data['referees'] as List).map((r) => Text(r['name'] ?? '', style: Theme.of(context).textTheme.bodyLarge)),
                  ],
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
