import 'package:flutter/foundation.dart';
import '../models/wallet_transaction.dart';

class WalletController with ChangeNotifier {
  WalletState _state = const WalletState();

  WalletState get state => _state;
  int get balance => _state.balance;
  List<Txn> get transactions => _state.txns;

  void addMoney100() {
    final t = Txn.create(
      type: TxnType.addMoney,
      amount: 100,
      note: 'Sandbox add',
    );
    _state = _state.copyWith(
      balance: _state.balance + 100,
      txns: [t, ..._state.txns],
    );
    notifyListeners();
  }

  bool debitForJoin(int entryFee, {required String note}) {
    if (_state.balance < entryFee) return false;
    final t = Txn.create(
      type: TxnType.joinContest,
      amount: entryFee,
      note: note,
    );
    _state = _state.copyWith(
      balance: _state.balance - entryFee,
      txns: [t, ..._state.txns],
    );
    notifyListeners();
    return true;
  }

  void creditPrize(int amount, {String? note}) {
    final t = Txn.create(
      type: TxnType.prizeWon,
      amount: amount,
      note: note ?? 'Prize credit',
    );
    _state = _state.copyWith(
      balance: _state.balance + amount,
      txns: [t, ..._state.txns],
    );
    notifyListeners();
  }

  void reset() {
    _state = const WalletState();
    notifyListeners();
  }
}