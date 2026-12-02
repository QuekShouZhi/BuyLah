import 'package:equatable/equatable.dart';

class ReceiptLine extends Equatable {
  final String name;
  final double amount;

  const ReceiptLine(this.name, this.amount);

  @override
  List<Object?> get props => [name, amount];
}
