import 'dart:math';
import '../models/contest.dart';
import '../models/joined_contest.dart';
import '../models/match.dart';
import '../models/leaderboard.dart';

class ApiService {
  // Mock data
  static final List<Match> _mockMatches = [
    Match(
      id: '1',
      sport: 'Cricket',
      team1: 'Mumbai Indians',
      team2: 'Chennai Super Kings',
      startTime: DateTime.now().add(const Duration(days: 1)),
      status: 'upcoming',
    ),
    Match(
      id: '2',
      sport: 'Cricket',
      team1: 'Royal Challengers Bangalore',
      team2: 'Kolkata Knight Riders',
      startTime: DateTime.now().add(const Duration(days: 2)),
      status: 'upcoming',
    ),
  ];

  static final List<Contest> _mockContests = [
    Contest(
      id: '1',
      matchId: '1',
      name: 'Mega Contest',
      entryFee: 25,
      prizePool: 100000,
      spots: 1000,
      filled: 750,
      maxEntriesPerUser: 5,
      bonusCapPercent: 10,
    ),
    Contest(
      id: '2',
      matchId: '1',
      name: 'Winner Takes All',
      entryFee: 50,
      prizePool: 50000,
      spots: 500,
      filled: 480,
      maxEntriesPerUser: 1,
      bonusCapPercent: 15,
    ),
    Contest(
      id: '3',
      matchId: '2',
      name: 'Mini Contest',
      entryFee: 10,
      prizePool: 10000,
      spots: 100,
      filled: 85,
      maxEntriesPerUser: 3,
      bonusCapPercent: 5,
    ),
  ];

  static final List<JoinedContest> _mockJoinedContests = [
    JoinedContest(
      joinId: '1',
      contestId: '1',
      matchId: '1',
      teamId: 'team1',
      entryFee: 25,
      joinedAt: DateTime.now().subtract(const Duration(days: 1)),
      status: 'upcoming',
    ),
  ];

  // API methods
  Future<List<Contest>> getContests({String? matchId}) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    if (matchId != null) {
      return _mockContests.where((contest) => contest.matchId == matchId).toList();
    }
    return _mockContests;
  }

  Future<Map<String, dynamic>> joinContest({
    required String contestId,
    required String teamId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    
    // Find the contest
    final contest = _mockContests.firstWhere((c) => c.id == contestId);
    
    // Check if contest is full
    if (contest.isFull) {
      throw ApiException('CONTEST_FULL');
    }
    
    // Check if match is locked (in real app, this would be based on match start time)
    final match = _mockMatches.firstWhere((m) => m.id == contest.matchId);
    if (match.status != 'upcoming') {
      throw ApiException('MATCH_LOCKED');
    }
    
    // Check if user has reached max entries
    final userEntries = _mockJoinedContests
        .where((jc) => jc.contestId == contestId)
        .length;
    if (userEntries >= contest.maxEntriesPerUser) {
      throw ApiException('MAX_ENTRIES_REACHED');
    }
    
    // Create joined contest
    final joinedContest = JoinedContest(
      joinId: DateTime.now().millisecondsSinceEpoch.toString(),
      contestId: contestId,
      matchId: contest.matchId,
      teamId: teamId,
      entryFee: contest.entryFee,
      joinedAt: DateTime.now(),
      status: 'upcoming',
    );
    
    _mockJoinedContests.add(joinedContest);
    
    // Update contest filled count
    final contestIndex = _mockContests.indexWhere((c) => c.id == contestId);
    if (contestIndex != -1) {
      _mockContests[contestIndex] = Contest(
        id: contest.id,
        matchId: contest.matchId,
        name: contest.name,
        entryFee: contest.entryFee,
        prizePool: contest.prizePool,
        spots: contest.spots,
        filled: contest.filled + 1,
        maxEntriesPerUser: contest.maxEntriesPerUser,
        bonusCapPercent: contest.bonusCapPercent,
      );
    }
    
    return {
      'joinId': joinedContest.joinId,
      'joinedContest': {
        'joinId': joinedContest.joinId,
        'contestId': joinedContest.contestId,
        'matchId': joinedContest.matchId,
        'teamId': joinedContest.teamId,
        'entryFee': joinedContest.entryFee,
        'joinedAt': joinedContest.joinedAt.toIso8601String(),
        'status': joinedContest.status,
      },
    };
  }

  Future<List<JoinedContest>> getMyContests({String filter = 'all'}) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    
    switch (filter) {
      case 'upcoming':
        return _mockJoinedContests.where((jc) => jc.isUpcoming).toList();
      case 'live':
        return _mockJoinedContests.where((jc) => jc.isLive).toList();
      case 'completed':
        return _mockJoinedContests.where((jc) => jc.isCompleted).toList();
      default: // all
        return _mockJoinedContests;
    }
  }

  Future<Leaderboard> getLeaderboard(String contestId) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    
    // Generate mock leaderboard data
    final List<LeaderboardEntry> entries = [
      LeaderboardEntry(
        playerId: '1',
        playerName: 'You',
        teamName: 'Team Alpha',
        points: 1250,
        rank: 1,
        isCurrentUser: true,
      ),
      LeaderboardEntry(
        playerId: '2',
        playerName: 'Raj Patel',
        teamName: 'Mumbai Kings',
        points: 1150,
        rank: 2,
      ),
      LeaderboardEntry(
        playerId: '3',
        playerName: 'Priya Sharma',
        teamName: 'Delhi Warriors',
        points: 1100,
        rank: 3,
      ),
      LeaderboardEntry(
        playerId: '4',
        playerName: 'Amit Kumar',
        teamName: 'Chennai Bulls',
        points: 1050,
        rank: 4,
      ),
      LeaderboardEntry(
        playerId: '5',
        playerName: 'Sneha Gupta',
        teamName: 'Kolkata Thunder',
        points: 1000,
        rank: 5,
      ),
    ];
    
    return Leaderboard(
      contestId: contestId,
      entries: entries,
    );
  }

  Future<Map<String, dynamic>> getResults(String contestId) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    
    // In a real app, this would fetch actual results
    // For now, we'll return a placeholder
    return {
      'status': 'pending',
    };
  }
}

class ApiException implements Exception {
  final String code;
  
  ApiException(this.code);
  
  @override
  String toString() => 'ApiException: $code';
}