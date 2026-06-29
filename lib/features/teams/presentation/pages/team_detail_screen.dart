import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/team_detail_cubit.dart';
import '../../../../core/utils/injection_container.dart';
import '../../../../core/utils/team_logo.dart';
import '../../../../features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:intl/intl.dart';

class TeamDetailScreen extends StatelessWidget {
  final int teamId;

  const TeamDetailScreen({super.key, required this.teamId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<TeamDetailCubit>()..fetchTeamDetail(teamId)),
      ],
      child: const TeamDetailScreenView(),
    );
  }
}

class TeamDetailScreenView extends StatelessWidget {
  const TeamDetailScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Team Details'),
        ),
        body: BlocBuilder<TeamDetailCubit, TeamDetailState>(
          builder: (context, state) {
            if (state is TeamDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is TeamDetailError) {
              return Center(child: Padding(padding: const EdgeInsets.all(16.0), child: Text(state.message, textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 16))));
            } else if (state is TeamDetailLoaded) {
              final team = state.teamData;
              final teamId = team['id'] as int;
              
              List<Widget> formBadges = [];
              for (var match in state.pastMatches) {
                final homeTeamId = match['homeTeam']['id'];
                final isHome = homeTeamId == teamId;
                
                final winner = match['score']['winner']; // 'HOME_TEAM', 'AWAY_TEAM', 'DRAW'
                Color color = Colors.grey;
                String letter = '?';
                
                if (winner == 'DRAW') {
                  color = Colors.orange;
                  letter = 'D';
                } else if ((isHome && winner == 'HOME_TEAM') || (!isHome && winner == 'AWAY_TEAM')) {
                  color = Colors.green;
                  letter = 'W';
                } else {
                  color = Colors.red;
                  letter = 'L';
                }
                
                formBadges.add(Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
                  child: Text(letter, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                ));
              }

              return Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        TeamLogo(url: team['crest'] ?? '', width: 80, height: 80),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(team['name'] ?? 'Unknown Team', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            BlocBuilder<FavoritesCubit, FavoritesState>(
                              builder: (context, favState) {
                                final isFav = context.read<FavoritesCubit>().isFavoriteTeam(teamId);
                                return IconButton(
                                  icon: Icon(isFav ? Icons.star : Icons.star_border, color: isFav ? Colors.yellow : Colors.grey),
                                  onPressed: () => context.read<FavoritesCubit>().toggleFavoriteTeam(teamId, team['name'] ?? 'Unknown Team', team['crest'] ?? ''),
                                );
                              },
                            ),
                          ],
                        ),
                        if (formBadges.isNotEmpty)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('Form: ', style: TextStyle(fontWeight: FontWeight.bold)),
                              ...formBadges.reversed, // API usually returns oldest first, so reverse to show newest on right
                            ],
                          ),
                      ],
                    ),
                  ),
                  const TabBar(
                    tabs: [
                      Tab(text: 'Matches'),
                      Tab(text: 'Squad'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildMatchesTab(state.pastMatches, state.futureMatches),
                        _buildSquadTab(context, team['coach'], team['squad']),
                      ],
                    ),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildMatchesTab(List<dynamic> pastMatches, List<dynamic> futureMatches) {
    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        const Padding(padding: EdgeInsets.all(8.0), child: Text('Recent Results', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
        ...pastMatches.reversed.map((m) => _buildMatchTile(m)),
        const Divider(),
        const Padding(padding: EdgeInsets.all(8.0), child: Text('Upcoming Fixtures', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
        ...futureMatches.map((m) => _buildMatchTile(m)),
      ],
    );
  }

  Widget _buildMatchTile(dynamic match) {
    final home = match['homeTeam']['shortName'] ?? match['homeTeam']['name'];
    final away = match['awayTeam']['shortName'] ?? match['awayTeam']['name'];
    final homeScore = match['score']['fullTime']['home'];
    final awayScore = match['score']['fullTime']['away'];
    final isFinished = match['status'] == 'FINISHED';
    
    return Card(
      child: ListTile(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Text(home, textAlign: TextAlign.right)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                isFinished ? '$homeScore - $awayScore' : DateFormat('dd MMM HH:mm').format(DateTime.parse(match['utcDate']).toLocal()),
                style: TextStyle(fontWeight: FontWeight.bold, color: isFinished ? Colors.white : Colors.grey),
              ),
            ),
            Expanded(child: Text(away)),
          ],
        ),
      ),
    );
  }

  Widget _buildSquadTab(BuildContext context, dynamic coach, List<dynamic>? squad) {
    if (squad == null || squad.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.info_outline, size: 48, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                'Squad data is not available.',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'The free tier of the football-data.org API does not provide player lists for most teams.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }
    
    return ListView.builder(
      itemCount: squad.length + (coach != null ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == 0 && coach != null) {
          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(coach['name'] ?? 'Unknown Coach', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Coach'),
          );
        }
        
        final player = squad[coach != null ? index - 1 : index];
        return ListTile(
          leading: const Icon(Icons.person_outline),
          title: Text(player['name'] ?? 'Unknown Player'),
          subtitle: Text(player['position'] ?? 'Player'),
          trailing: Text(player['nationality'] ?? ''),
        );
      },
    );
  }
}
