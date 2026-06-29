import 'package:go_router/go_router.dart';
import '../../features/splash/presentation/pages/splash_screen.dart';
import '../../features/matches/presentation/pages/main_screen.dart';
import '../../features/matches/presentation/pages/match_detail_screen.dart';
import '../../features/competitions/presentation/pages/competition_detail_screen.dart';
import '../../features/teams/presentation/pages/team_detail_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: '/match_detail',
      builder: (context, state) {
        final matchId = state.extra as int;
        return MatchDetailScreen(matchId: matchId);
      },
    ),
    GoRoute(
      path: '/competition_detail',
      builder: (context, state) {
        final compCode = state.extra as String;
        return CompetitionDetailScreen(competitionCode: compCode);
      },
    ),
    GoRoute(
      path: '/team_detail',
      builder: (context, state) {
        final teamId = state.extra as int;
        return TeamDetailScreen(teamId: teamId);
      },
    ),
  ],
);
