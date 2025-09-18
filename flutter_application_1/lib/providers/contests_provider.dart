import 'package:flutter/foundation.dart';
import '../models/contest.dart';
import '../models/joined_contest.dart';
import '../models/leaderboard.dart';
import '../services/api_service.dart';

class ContestsProvider with ChangeNotifier {
  List<Contest> _contests = [];
  List<JoinedContest> _joinedContests = [];
  bool _loading = false;
  String? _error;

  List<Contest> get contests => _contests;
  List<JoinedContest> get joinedContests => _joinedContests;
  bool get loading => _loading;
  String? get error => _error;

  final ApiService _apiService = ApiService();

  Future<void> fetchContests({String? matchId}) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      _contests = await _apiService.getContests(matchId: matchId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<Leaderboard> getLeaderboard(String contestId) async {
    try {
      final leaderboard = await _apiService.getLeaderboard(contestId);
      return leaderboard;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> joinContest({
    required String contestId,
    required String teamId,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _apiService.joinContest(
        contestId: contestId,
        teamId: teamId,
      );

      // Add to joined contests
      final joinedContest = JoinedContest(
        joinId: result['joinedContest']['joinId'],
        contestId: result['joinedContest']['contestId'],
        matchId: result['joinedContest']['matchId'],
        teamId: result['joinedContest']['teamId'],
        entryFee: result['joinedContest']['entryFee'],
        joinedAt: DateTime.parse(result['joinedContest']['joinedAt']),
        status: result['joinedContest']['status'],
      );

      _joinedContests.add(joinedContest);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> fetchMyContests({String filter = 'all'}) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      _joinedContests = await _apiService.getMyContests(filter: filter);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}