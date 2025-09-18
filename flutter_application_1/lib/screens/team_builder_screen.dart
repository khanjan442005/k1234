import 'package:flutter/material.dart';
import '../data/fixtures_data.dart';
import '../models/wallet.dart';
import 'join_contest_screen.dart';

class TeamBuilderScreen extends StatefulWidget {
  final Fixture fixture;
  final Contest contest;

  const TeamBuilderScreen({
    super.key,
    required this.fixture,
    required this.contest,
  });

  @override
  State<TeamBuilderScreen> createState() => _TeamBuilderScreenState();
}

class _TeamBuilderScreenState extends State<TeamBuilderScreen> {
  final List<Player> selectedPlayers = [];
  double totalCredits = 100.0;
  double usedCredits = 0.0;

  // Validation rules
  final int minPlayers = 3;
  final int maxPlayers = 5;
  final int maxCredits = 100;

  void _togglePlayerSelection(Player player) {
    setState(() {
      if (selectedPlayers.contains(player)) {
        selectedPlayers.remove(player);
        usedCredits -= player.credits;
      } else {
        if (selectedPlayers.length < maxPlayers && (usedCredits + player.credits) <= maxCredits) {
          selectedPlayers.add(player);
          usedCredits += player.credits;
        }
      }
    });
  }

  bool _isPlayerSelected(Player player) {
    return selectedPlayers.contains(player);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Team Builder",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Contest info header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.3),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.contest.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "${widget.fixture.team1} vs ${widget.fixture.team2}",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${widget.fixture.date} at ${widget.fixture.time}",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Entry: ${widget.contest.entryFee}",
                      style: const TextStyle(
                        color: Colors.deepPurpleAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Prize: ${widget.contest.prize}",
                      style: const TextStyle(
                        color: Colors.deepPurpleAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Team stats
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text(
                      "Players",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      "${selectedPlayers.length}/$maxPlayers",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text(
                      "Credits",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      "${usedCredits.toStringAsFixed(1)}/$maxCredits",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text(
                      "Teams",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const Text(
                      "1/1",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Players list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Team 1 Players
                const Text(
                  "Team 1 Players",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                ...widget.fixture.team1Players.map((player) {
                  return _buildPlayerCard(player);
                }).toList(),
                const SizedBox(height: 16),
                // Team 2 Players
                const Text(
                  "Team 2 Players",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                ...widget.fixture.team2Players.map((player) {
                  return _buildPlayerCard(player);
                }).toList(),
              ],
            ),
          ),
          // Join button
          Container(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: selectedPlayers.length >= minPlayers
                  ? () {
                      // Navigate to join contest screen
                      _navigateToJoinContest(context);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedPlayers.length >= minPlayers
                    ? Colors.deepPurple
                    : Colors.grey,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                selectedPlayers.length >= minPlayers
                    ? "Continue to Join"
                    : "Select at least $minPlayers players",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerCard(Player player) {
    bool isSelected = _isPlayerSelected(player);
    return GestureDetector(
      onTap: () => _togglePlayerSelection(player),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.deepPurple.withOpacity(0.3)
              : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? Colors.deepPurpleAccent
                : Colors.white.withOpacity(0.2),
          ),
        ),
        child: Row(
          children: [
            // Player name and role
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    player.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    player.role,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            // Points and credits
            Column(
              children: [
                Text(
                  "${player.points} pts",
                  style: const TextStyle(
                    color: Colors.deepPurpleAccent,
                    fontSize: 12,
                  ),
                ),
                Text(
                  "${player.credits} cr",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            // Selection indicator
            Icon(
              isSelected ? Icons.check_circle : Icons.add_circle_outline,
              color: isSelected ? Colors.deepPurpleAccent : Colors.white70,
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToJoinContest(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => JoinContestScreen(
          fixture: widget.fixture,
          contest: widget.contest,
          selectedPlayers: selectedPlayers,
        ),
      ),
    );
    
    // If join was successful, go back to home
    if (result == true) {
      Navigator.pop(context);
    }
  }
}