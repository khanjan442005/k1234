import 'package:flutter/material.dart';

class TeamCardWidget extends StatelessWidget {
  final String teamName;
  final String nextMatch;
  final String time;
  final String lastResult;
  final String injuryUpdate;

  const TeamCardWidget({
    super.key,
    required this.teamName,
    required this.nextMatch,
    required this.time,
    required this.lastResult,
    required this.injuryUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.deepPurple.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Team Logo + Name
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.sports_soccer, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Text(
                teamName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Next Match
          Text(
            "Next: $nextMatch – $time",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          // Last Match Result
          Text(
            "Last: $lastResult",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          // Injury Updates
          Text(
            "Injury: $injuryUpdate",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}