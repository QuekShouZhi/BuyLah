part of 'notifications_bloc.dart';

abstract class NotificationsEvent extends Equatable {
  const NotificationsEvent();

  @override
  List<Object?> get props => [];
}

class NotificationsStarted extends NotificationsEvent {
  const NotificationsStarted();
}

class NotificationsAllMarkedRead extends NotificationsEvent {
  const NotificationsAllMarkedRead();
}

class NotificationsDismissed extends NotificationsEvent {
  final String id;
  const NotificationsDismissed(this.id);

  @override
  List<Object?> get props => [id];
}
