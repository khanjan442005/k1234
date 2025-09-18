import 'package:uuid/uuid.dart';

enum TxnType { addMoney, joinContest, prizeWon }

class Txn {
  final String id;
  final TxnType type;
  final int amount; // always positive, INR
  final DateTime createdAt;
  final String? note;

  Txn({
    required this.id,
    required this.type,
    required this.amount,
    required this.createdAt,
    this.note,
  });

  factory Txn.create({
    required TxnType type,
    required int amount,
    String? note,
  }) {
    return Txn(
      id: const Uuid().v4(),
      type: type,
      amount: amount,
      createdAt: DateTime.now(),
      note: note,
    );
  }

  String get displayAmount {
    final sign = type == TxnType.joinContest ? '-' : '+';
    return '$sign₹$amount';
  }

  String get title {
    switch (type) {
      case TxnType.addMoney:
        return 'Add Money';
      case TxnType.joinContest:
        return 'Contest Entry';
      case TxnType.prizeWon:
        return 'Prize Won';
    }
  }

  String get subtitle {
    return note ?? '';
  }
}

class WalletState {
  final int balance;
  final List<Txn> txns;

  const WalletState({
    this.balance = 0,
    this.txns = const [],
  });

  WalletState copyWith({
    int? balance,
    List<Txn>? txns,
  }) {
    return WalletState(
      balance: balance ?? this.balance,
      txns: txns ?? this.txns,
    );
  }
}