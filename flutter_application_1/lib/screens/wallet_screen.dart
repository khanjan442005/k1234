import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/wallet_transaction.dart';
import '../providers/wallet_provider.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wallet')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<WalletController>(
          builder: (context, wallet, child) {
            return Column(
              children: [
                _BalanceCard(balance: wallet.balance),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => wallet.addMoney100(),
                        child: const Text('Add ₹100'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => wallet.creditPrize(50, note: 'Mock prize'),
                        child: const Text('Prize +₹50'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => wallet.reset(),
                      icon: const Icon(Icons.refresh),
                      tooltip: 'Reset',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Recent Transactions',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: wallet.transactions.isEmpty
                      ? const Center(child: Text('No transactions yet'))
                      : ListView.builder(
                          itemCount: wallet.transactions.length,
                          itemBuilder: (_, i) => _TxnTile(txn: wallet.transactions[i]),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  final int balance;
  const _BalanceCard({required this.balance});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.account_balance_wallet, size: 28),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Current Balance'),
                Text(
                  '₹$balance',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TxnTile extends StatelessWidget {
  final Txn txn;
  const _TxnTile({required this.txn});

  @override
  Widget build(BuildContext context) {
    final isCredit = txn.type == TxnType.addMoney || txn.type == TxnType.prizeWon;
    final color = isCredit ? Colors.green : Colors.red;
    final subtitle = txn.subtitle;

    return ListTile(
      leading: Icon(
        txn.type == TxnType.addMoney
            ? Icons.add_card
            : txn.type == TxnType.prizeWon
                ? Icons.emoji_events
                : Icons.sports_esports,
        color: color,
      ),
      title: Text('${txn.title} • ${_formatDate(txn.createdAt)}'),
      subtitle: subtitle.isEmpty ? null : Text(subtitle),
      trailing: Text(
        txn.displayAmount,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class AddMoneySheet extends StatelessWidget {
  const AddMoneySheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Insufficient balance'),
          const SizedBox(height: 8),
          Consumer<WalletController>(
            builder: (context, wallet, child) {
              return ElevatedButton(
                onPressed: () {
                  wallet.addMoney100();
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('₹100 added (sandbox)')),
                  );
                },
                child: const Text('Add ₹100 (Sandbox)'),
              );
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}