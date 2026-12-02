import 'package:equatable/equatable.dart';

import 'app_country.dart';

/// A supermarket or market the user can save as a favourite.
class SavedStore extends Equatable {
  final String id;
  final String name;
  final AppCountry country;
  final bool isSaved;

  const SavedStore({
    required this.id,
    required this.name,
    required this.country,
    required this.isSaved,
  });

  SavedStore copyWith({bool? isSaved}) {
    return SavedStore(
      id: id,
      name: name,
      country: country,
      isSaved: isSaved ?? this.isSaved,
    );
  }

  @override
  List<Object?> get props => [id, name, country, isSaved];
}
