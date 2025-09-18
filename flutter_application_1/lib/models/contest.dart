// Contest model
class Contest {
  final String id;
  final String matchId;
  final String name;
  final int entryFee;
  final int prizePool;
  final int spots;
  final int filled;
  final int maxEntriesPerUser;
  final int bonusCapPercent;

  Contest({
    required this.id,
    required this.matchId,
    required this.name,
    required this.entryFee,
    required this.prizePool,
    required this.spots,
    required this.filled,
    required this.maxEntriesPerUser,
    required this.bonusCapPercent,
  });

  bool get isFull => filled >= spots;
  
  int get availableSpots => spots - filled;
  
  double get fillPercentage => spots > 0 ? (filled / spots) * 100 : 0;
}