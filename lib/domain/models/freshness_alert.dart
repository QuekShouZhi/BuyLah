import 'package:equatable/equatable.dart';

class FreshnessAlert extends Equatable {
  final String icon;
  final String name;
  final int daysLeft;

  const FreshnessAlert({
    required this.icon,
    required this.name,
    required this.daysLeft,
  });

  bool get isUrgent => daysLeft <= 2;

  @override
  List<Object?> get props => [icon, name, daysLeft];
}
