// Leaderboard model
class LeaderboardEntry {
  final String playerId;
  final String playerName;
  final String teamName;
  final int points;
  final int rank;
  final bool isCurrentUser;

  LeaderboardEntry({
    required this.playerId,
    required this.playerName,
    required this.teamName,
    required this.points,
    required this.rank,
    this.isCurrentUser = false,
  });
}

class Leaderboard {
  final String contestId;
  final List<LeaderboardEntry> entries;

  Leaderboard({
    required this.contestId,
    required this.entries,
  });

  // Get current user's entry if exists
  LeaderboardEntry? get currentUserEntry {
    try {
      return entries.firstWhere((entry) => entry.isCurrentUser);
    } catch (e) {
      return entries.isEmpty ? null : entries.first;
    }
  }

  // Get top entries (3-5 players as requested)
  List<LeaderboardEntry> get topEntries {
    return entries.take(5).toList();
  }
}