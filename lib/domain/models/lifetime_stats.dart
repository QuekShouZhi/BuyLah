import 'package:equatable/equatable.dart';

class LifetimeStats extends Equatable {
  final int receiptsScanned;
  final int cashLogs;
  final int marketsVisited;

  const LifetimeStats({
    required this.receiptsScanned,
    required this.cashLogs,
    required this.marketsVisited,
  });

  @override
  List<Object?> get props => [receiptsScanned, cashLogs, marketsVisited];
}
