import 'package:equatable/equatable.dart';

import 'family_member.dart';

class FamilyGroup extends Equatable {
  final String name;
  final List<FamilyMember> members;

  const FamilyGroup({required this.name, required this.members});

  @override
  List<Object?> get props => [name, members];
}
