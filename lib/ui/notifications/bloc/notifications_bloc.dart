import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/user_repository.dart';
import '../../../domain/models/app_notification.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  final UserRepository _repository;

  NotificationsBloc({required this._repository}) : super(const NotificationsState()) {
    on<NotificationsStarted>(_onStarted);
    on<NotificationsAllMarkedRead>(_onAllMarkedRead);
    on<NotificationsDismissed>(_onDismissed);
  }

  Future<void> _onStarted(
    NotificationsStarted event,
    Emitter<NotificationsState> emit,
  ) async {
    emit(state.copyWith(status: NotificationsStatus.loading));
    final notifications = await _repository.getNotifications();
    emit(state.copyWith(status: NotificationsStatus.loaded, notifications: notifications));
  }

  void _onAllMarkedRead(
    NotificationsAllMarkedRead event,
    Emitter<NotificationsState> emit,
  ) {
    emit(state.copyWith(
      notifications: state.notifications.map((n) => n.copyWith(isRead: true)).toList(),
    ));
  }

  void _onDismissed(NotificationsDismissed event, Emitter<NotificationsState> emit) {
    emit(state.copyWith(
      notifications: state.notifications.where((n) => n.id != event.id).toList(),
    ));
  }
}
