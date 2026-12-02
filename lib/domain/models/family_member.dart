import 'package:equatable/equatable.dart';

class FamilyMember extends Equatable {
  final String name;
  final String role;

  const FamilyMember({required this.name, required this.role});

  @override
  List<Object?> get props => [name, role];
}
