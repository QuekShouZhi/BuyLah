import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String name;
  final String city;

  const UserProfile({required this.name, required this.city});

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  @override
  List<Object?> get props => [name, city];
}
