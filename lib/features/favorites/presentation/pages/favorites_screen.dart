import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/favorites_cubit.dart';
import '../../../../core/utils/team_logo.dart';
import 'package:go_router/go_router.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FavoritesScreenView();
  }
}

class FavoritesScreenView extends StatelessWidget {
  const FavoritesScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoaded) {
            if (state.favoriteTeams.isEmpty) {
              return const Center(child: Text('No favorites added yet.\nClick on a star icon in match details to add a team!', textAlign: TextAlign.center));
            }
            return ListView.builder(
              itemCount: state.favoriteTeams.length,
              itemBuilder: (context, index) {
                final team = state.favoriteTeams[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      context.push('/team_detail', extra: team['id']);
                    },
                    child: ListTile(
                      leading: TeamLogo(url: team['crest'], width: 40, height: 40),
                      title: Text(team['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.grey),
                        onPressed: () {
                          context.read<FavoritesCubit>().toggleFavoriteTeam(team['id'], team['name'], team['crest']);
                        },
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
