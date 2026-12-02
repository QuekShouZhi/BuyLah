part of 'profile_bloc.dart';

enum ProfileStatus { initial, loading, loaded }

class ProfileState extends Equatable {
  final ProfileStatus status;
  final UserProfile? profile;
  final LifetimeStats? stats;
  final List<SavedStore> stores;
  final FamilyGroup? family;

  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.stats,
    this.stores = const [],
    this.family,
  });

  ProfileState copyWith({
    ProfileStatus? status,
    UserProfile? profile,
    LifetimeStats? stats,
    List<SavedStore>? stores,
    FamilyGroup? family,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      stats: stats ?? this.stats,
      stores: stores ?? this.stores,
      family: family ?? this.family,
    );
  }

  @override
  List<Object?> get props => [status, profile, stats, stores, family];
}
