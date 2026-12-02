part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class ProfileStarted extends ProfileEvent {
  const ProfileStarted();
}

/// Save or un-save a supermarket.
class ProfileStoreToggled extends ProfileEvent {
  final String storeId;
  const ProfileStoreToggled(this.storeId);

  @override
  List<Object?> get props => [storeId];
}
