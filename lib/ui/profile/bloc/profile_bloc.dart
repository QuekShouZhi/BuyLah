import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/user_repository.dart';
import '../../../domain/models/family_group.dart';
import '../../../domain/models/lifetime_stats.dart';
import '../../../domain/models/saved_store.dart';
import '../../../domain/models/user_profile.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final UserRepository _repository;

  ProfileBloc({required this._repository}) : super(const ProfileState()) {
    on<ProfileStarted>(_onStarted);
    on<ProfileStoreToggled>(_onStoreToggled);
  }

  Future<void> _onStarted(ProfileStarted event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.loading));
    final profile = await _repository.getProfile();
    final stats = await _repository.getLifetimeStats();
    final stores = await _repository.getSavedStores();
    final family = await _repository.getFamilyGroup();
    emit(state.copyWith(
      status: ProfileStatus.loaded,
      profile: profile,
      stats: stats,
      stores: stores,
      family: family,
    ));
  }

  void _onStoreToggled(ProfileStoreToggled event, Emitter<ProfileState> emit) {
    emit(state.copyWith(
      stores: state.stores
          .map((store) => store.id == event.storeId ? store.copyWith(isSaved: !store.isSaved) : store)
          .toList(),
    ));
  }
}
