// Wallet model with single balance
class Wallet {
  final int balance;
  
  Wallet({required this.balance});

  Wallet copyWith({int? balance}) {
    return Wallet(balance: balance ?? this.balance);
  }
}