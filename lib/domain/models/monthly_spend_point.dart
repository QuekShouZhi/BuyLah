import 'package:equatable/equatable.dart';

class MonthlySpendPoint extends Equatable {
  final String monthLabel;
  final double amount;

  const MonthlySpendPoint(this.monthLabel, this.amount);

  @override
  List<Object?> get props => [monthLabel, amount];
}
