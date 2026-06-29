import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/competition_detail_cubit.dart';
import '../../../../core/utils/injection_container.dart';
import '../../../../core/utils/team_logo.dart';
import 'package:go_router/go_router.dart';

class CompetitionDetailScreen extends StatelessWidget {
  final String competitionCode;

  const CompetitionDetailScreen({super.key, required this.competitionCode});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CompetitionDetailCubit>()..fetchStandings(competitionCode),
      child: const CompetitionDetailScreenView(),
    );
  }
}

class CompetitionDetailScreenView extends StatelessWidget {
  const CompetitionDetailScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('League Detail'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Standings'),
              Tab(text: 'Fixtures'),
              Tab(text: 'Results'),
              Tab(text: 'Top Scorers'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            BlocBuilder<CompetitionDetailCubit, CompetitionDetailState>(
              builder: (context, state) {
                if (state is CompetitionDetailLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CompetitionDetailError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 16),
                      ),
                    ),
                  );
                } else if (state is CompetitionDetailLoaded) {
                  final standingsList = state.standingsData['standings'] as List?;
                  if (standingsList == null || standingsList.isEmpty) {
                    return const Center(child: Text('No standings available.'));
                  }

                  final table = standingsList[0]['table'] as List?;
                  if (table == null || table.isEmpty) {
                    return const Center(child: Text('No standings available.'));
                  }

                  return ListView.builder(
                    itemCount: table.length,
                    itemBuilder: (context, index) {
                      final teamRow = table[index];
                      final pos = teamRow['position'];
                      final teamName = teamRow['team']['name'];
                      final played = teamRow['playedGames'];
                      final won = teamRow['won'];
                      final drawn = teamRow['draw'];
                      final lost = teamRow['lost'];
                      final points = teamRow['points'];
                      final goalsFor = teamRow['goalsFor'];
                      final goalsAgainst = teamRow['goalsAgainst'];

                      final crest = teamRow['team']['crest'] ?? '';

                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            context.push('/team_detail', extra: teamRow['team']['id']);
                          },
                          child: ListTile(
                            leading: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(pos.toString(), style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary)),
                                const SizedBox(width: 8),
                                TeamLogo(url: crest, width: 30, height: 30),
                              ],
                            ),
                            title: Text(teamName, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('P: $played | W: $won | D: $drawn | L: $lost | GF: $goalsFor | GA: $goalsAgainst'),
                            trailing: Text('$points pts', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary, fontSize: 16)),
                          ),
                        ),
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            const Center(child: Text('Fixtures coming soon')),
            const Center(child: Text('Results coming soon')),
            const Center(child: Text('Top Scorers coming soon')),
          ],
        ),
      ),
    );
  }
}
