import 'package:equatable/equatable.dart';

/// Result of the "What is this?" AI lookup.
class ItemLookupResult extends Equatable {
  final String icon;
  final String shortName;
  final String title;
  final String description;
  final String listText;

  const ItemLookupResult({
    required this.icon,
    required this.shortName,
    required this.title,
    required this.description,
    required this.listText,
  });

  @override
  List<Object?> get props => [icon, shortName, title, description, listText];
}
