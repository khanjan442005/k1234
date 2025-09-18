import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/joined_contest.dart';
import '../models/contest.dart' as contest_model;
import '../providers/contests_provider.dart';
import '../screens/leaderboard_screen.dart';
import '../data/fixtures_data.dart';

class MyContestsScreen extends StatefulWidget {
  const MyContestsScreen({super.key});

  @override
  State<MyContestsScreen> createState() => _MyContestsScreenState();
}

class _MyContestsScreenState extends State<MyContestsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _tabs = ['Upcoming', 'Live', 'Completed', 'All'];
  String _currentFilter = 'all';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    
    // Listen to tab changes
    _tabController.addListener(_handleTabSelection);
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    super.dispose();
  }

  void _handleTabSelection() {
    if (_tabController.indexIsChanging) {
      setState(() {
        _currentFilter = _tabs[_tabController.index].toLowerCase();
      });
      
      // Fetch contests for the selected filter
      final contestsProvider = Provider.of<ContestsProvider>(context, listen: false);
      contestsProvider.fetchMyContests(filter: _currentFilter);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "My Contests",
          style: TextStyle(color: Colors.white),
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: _tabs.map((String name) => Tab(text: name)).toList(),
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
        ),
      ),
      body: Consumer<ContestsProvider>(
        builder: (context, contestsProvider, child) {
          if (contestsProvider.loading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
              ),
            );
          }

          if (contestsProvider.error != null) {
            return Center(
              child: Text(
                contestsProvider.error!,
                style: const TextStyle(color: Colors.white70),
              ),
            );
          }

          // Filter contests based on current tab
          List<JoinedContest> filteredContests = [];
          switch (_currentFilter) {
            case 'upcoming':
              filteredContests = contestsProvider.joinedContests
                  .where((contest) => contest.isUpcoming)
                  .toList();
              break;
            case 'live':
              filteredContests = contestsProvider.joinedContests
                  .where((contest) => contest.isLive)
                  .toList();
              break;
            case 'completed':
              filteredContests = contestsProvider.joinedContests
                  .where((contest) => contest.isCompleted)
                  .toList();
              break;
            default: // all
              filteredContests = contestsProvider.joinedContests;
          }

          if (filteredContests.isEmpty) {
            return const Center(
              child: Text(
                "No contests found",
                style: TextStyle(color: Colors.white70),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await contestsProvider.fetchMyContests(filter: _currentFilter);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredContests.length,
              itemBuilder: (context, index) {
                return _buildContestCard(filteredContests[index]);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildContestCard(JoinedContest contest) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contest header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "₹${contest.entryFee}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(contest.status),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    contest.status.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Contest details
            Text(
              "Contest: #${contest.contestId}",
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Joined: ${contest.joinedAt.toString().split(' ')[0]}",
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            // Team summary
            Text(
              "Team: ${contest.teamId}",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),
            // Action buttons
            if (contest.isCompleted)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    "Results processing…",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () {
                      // Navigate to leaderboard screen
                      _navigateToLeaderboard(context, contest);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.deepPurple),
                    ),
                    child: const Text(
                      "View Leaderboard",
                      style: TextStyle(color: Colors.deepPurple),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'upcoming':
        return Colors.deepPurple;
      case 'live':
        return Colors.green;
      case 'completed':
        return Colors.grey;
      default:
        return Colors.deepPurple;
    }
  }

  void _navigateToLeaderboard(BuildContext context, JoinedContest contest) {
    // Find the contest details for this joined contest
    final contestsProvider = Provider.of<ContestsProvider>(context, listen: false);
    
    // For now, we'll create a mock contest since we don't have the full contest data
    final contestModel = contest_model.Contest(
      id: contest.contestId,
      matchId: contest.matchId,
      name: 'Contest #${contest.contestId.substring(0, 4)}',
      entryFee: contest.entryFee,
      prizePool: 10000,
      spots: 100,
      filled: 85,
      maxEntriesPerUser: 3,
      bonusCapPercent: 10,
    );
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LeaderboardScreen(
          contestId: contest.contestId,
          contest: contestModel,
        ),
      ),
    );
  }
}