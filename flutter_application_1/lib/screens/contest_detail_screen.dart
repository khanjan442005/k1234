import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contest.dart';
import '../providers/contests_provider.dart';
import '../providers/wallet_provider.dart';
import '../screens/wallet_screen.dart';

class ContestDetailScreen extends StatefulWidget {
  final Contest contest;

  const ContestDetailScreen({
    super.key,
    required this.contest,
  });

  @override
  State<ContestDetailScreen> createState() => _ContestDetailScreenState();
}

class _ContestDetailScreenState extends State<ContestDetailScreen> {
  String _selectedTeamId = 'team1'; // In a real app, this would be from user's teams

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Contest Details",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer2<ContestsProvider, WalletController>(
        builder: (context, contestsProvider, walletProvider, child) {
          return Column(
            children: [
              // Contest header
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
                      widget.contest.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Prize Pool: ₹${widget.contest.prizePool}",
                      style: const TextStyle(
                        color: Colors.deepPurpleAccent,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Spots: ${widget.contest.filled}/${widget.contest.spots} filled",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: widget.contest.fillPercentage / 100,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.deepPurpleAccent),
                    ),
                  ],
                ),
              ),
              // Entry fee and wallet info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Entry Fee: ₹${widget.contest.entryFee}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Your Balance:",
                          style: TextStyle(color: Colors.white70),
                        ),
                        Text(
                          "₹${walletProvider.balance}",
                          style: TextStyle(
                            color: walletProvider.balance >= widget.contest.entryFee 
                                ? Colors.green 
                                : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Team selector
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Select Team:",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // In a real app, this would be a list of user's teams
                    RadioListTile<String>(
                      title: const Text(
                        "Team 1",
                        style: TextStyle(color: Colors.white),
                      ),
                      value: 'team1',
                      groupValue: _selectedTeamId,
                      onChanged: (value) {
                        setState(() {
                          _selectedTeamId = value!;
                        });
                      },
                      activeColor: Colors.deepPurpleAccent,
                    ),
                    const Divider(color: Colors.white30),
                    TextButton(
                      onPressed: () {
                        // Navigate to team builder screen
                        // In a real app, you would navigate to the team builder
                      },
                      child: const Text(
                        "+ Create New Team",
                        style: TextStyle(color: Colors.deepPurpleAccent),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Join button
              Container(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  onPressed: () {
                    _joinContest(contestsProvider, walletProvider);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Join Contest",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _joinContest(ContestsProvider contestsProvider, WalletController walletProvider) {
    // First check if user has sufficient funds
    if (walletProvider.balance < widget.contest.entryFee) {
      // Show insufficient balance sheet
      showModalBottomSheet(
        context: context,
        builder: (_) => const AddMoneySheet(),
      );
      return;
    }
    
    // Deduct from wallet
    final success = walletProvider.debitForJoin(
      widget.contest.entryFee, 
      note: 'Contest ${widget.contest.name}'
    );
    
    if (!success) {
      // This shouldn't happen since we checked balance above, but just in case
      showModalBottomSheet(
        context: context,
        builder: (_) => const AddMoneySheet(),
      );
      return;
    }
    
    // Join the contest
    contestsProvider.joinContest(
      contestId: widget.contest.id,
      teamId: _selectedTeamId,
    );
    
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Joined contest successfully!"),
        backgroundColor: Colors.deepPurple,
      ),
    );
    
    // Navigate back to the previous screen
    Navigator.pop(context);
  }
}
