class MatchEntity {
  final int id;
  final String status;
  final int homeTeamId;
  final String homeTeamName;
  final String homeTeamCrest;
  final int awayTeamId;
  final String awayTeamName;
  final String awayTeamCrest;
  final int? homeScore;
  final int? awayScore;
  final DateTime utcDate;

  MatchEntity({
    required this.id,
    required this.status,
    required this.homeTeamId,
    required this.homeTeamName,
    required this.homeTeamCrest,
    required this.awayTeamId,
    required this.awayTeamName,
    required this.awayTeamCrest,
    this.homeScore,
    this.awayScore,
    required this.utcDate,
  });
}
