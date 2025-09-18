// JoinedContest model
class JoinedContest {
  final String joinId;
  final String contestId;
  final String matchId;
  final String teamId;
  final int entryFee;
  final DateTime joinedAt;
  final String status; // upcoming|live|completed
  final int? rank;
  final int? winnings;

  JoinedContest({
    required this.joinId,
    required this.contestId,
    required this.matchId,
    required this.teamId,
    required this.entryFee,
    required this.joinedAt,
    required this.status,
    this.rank,
    this.winnings,
  });
  
  bool get isUpcoming => status == 'upcoming';
  bool get isLive => status == 'live';
  bool get isCompleted => status == 'completed';
}