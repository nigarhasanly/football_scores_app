import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/matches_cubit.dart';
import '../../../../features/favorites/presentation/cubit/favorites_cubit.dart';
import '../../../../core/utils/injection_container.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MatchesCubit>()..fetchMatches(DateTime.now()),
      child: const HomeScreenView(),
    );
  }
}

class HomeScreenView extends StatefulWidget {
  const HomeScreenView({super.key});

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<HomeScreenView> {
  DateTime _selectedDate = DateTime.now();

  void _selectDate(BuildContext context) async {
    final cubit = context.read<MatchesCubit>();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      cubit.fetchMatches(_selectedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Football Scores'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => _selectDate(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Matches for ${DateFormat('MMM dd, yyyy').format(_selectedDate)}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<MatchesCubit, MatchesState>(
              builder: (context, state) {
                if (state is MatchesLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is MatchesError) {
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
                } else if (state is MatchesLoaded) {
                  if (state.matches.isEmpty) {
                    return const Center(child: Text('No matches found for this date.'));
                  }
                  
                  return BlocBuilder<FavoritesCubit, FavoritesState>(
                    builder: (context, favState) {
                      final matches = List.of(state.matches);
                      if (favState is FavoritesLoaded) {
                        final favIds = favState.favoriteTeams.map((e) => e['id'] as int).toList();
                        matches.sort((a, b) {
                          final aIsFav = favIds.contains(a.homeTeamId) || favIds.contains(a.awayTeamId);
                          final bIsFav = favIds.contains(b.homeTeamId) || favIds.contains(b.awayTeamId);
                          if (aIsFav && !bIsFav) return -1;
                          if (!aIsFav && bIsFav) return 1;
                          return 0; // Keep original order otherwise
                        });
                      }
                      
                      return ListView.builder(
                        itemCount: matches.length,
                        itemBuilder: (context, index) {
                          final match = matches[index];
                          final isFavMatch = favState is FavoritesLoaded && 
                              (favState.favoriteTeams.any((t) => t['id'] == match.homeTeamId) || favState.favoriteTeams.any((t) => t['id'] == match.awayTeamId));
                          return Card(
                            child: InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: () {
                                context.push('/match_detail', extra: match.id);
                              },
                              child: ListTile(
                                title: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(child: Text(match.homeTeamName, textAlign: TextAlign.right)),
                                    const Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                                      child: Text('vs', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                                    ),
                                    Expanded(child: Text(match.awayTeamName)),
                                  ],
                                ),
                                subtitle: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 8.0),
                                      child: Text(
                                        match.status == 'FINISHED' || match.status == 'IN_PLAY' || match.status == 'PAUSED'
                                            ? '${match.homeScore ?? 0} - ${match.awayScore ?? 0}'
                                            : DateFormat('HH:mm').format(match.utcDate.toLocal()),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: match.status == 'IN_PLAY' ? Theme.of(context).colorScheme.primary : null,
                                        ),
                                      ),
                                    ),
                                    if (isFavMatch)
                                      const Padding(
                                        padding: EdgeInsets.only(top: 4.0),
                                        child: Icon(Icons.star, color: Colors.yellow, size: 16),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
                return const Center(child: Text('Select a date'));
              },
            ),
          ),
        ],
      ),
    );
  }
}
