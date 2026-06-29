import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/competitions_cubit.dart';
import '../cubit/competitions_state.dart';
import '../../../../core/utils/injection_container.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CompetitionsScreen extends StatelessWidget {
  const CompetitionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CompetitionsCubit>()..fetchCompetitions(),
      child: const CompetitionsScreenView(),
    );
  }
}

class CompetitionsScreenView extends StatelessWidget {
  const CompetitionsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Competitions'),
      ),
      body: BlocBuilder<CompetitionsCubit, CompetitionsState>(
        builder: (context, state) {
          if (state is CompetitionsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CompetitionsError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            );
          } else if (state is CompetitionsLoaded) {
            if (state.competitions.isEmpty) {
              return const Center(child: Text('No competitions found.'));
            }
            return ListView.builder(
              itemCount: state.competitions.length,
              itemBuilder: (context, index) {
                final comp = state.competitions[index];
                return Card(
                  child: ListTile(
                    leading: comp.emblem.isNotEmpty
                        ? (comp.emblem.endsWith('.svg')
                            ? SvgPicture.network(comp.emblem, width: 40, height: 40)
                            : Image.network(comp.emblem, width: 40, height: 40, errorBuilder: (c, o, s) => const Icon(Icons.emoji_events)))
                        : const Icon(Icons.emoji_events, size: 40),
                    title: Text(comp.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(comp.type),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      context.push('/competition_detail', extra: comp.code);
                    },
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
