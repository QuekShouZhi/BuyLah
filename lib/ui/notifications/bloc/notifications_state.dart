part of 'notifications_bloc.dart';

enum NotificationsStatus { initial, loading, loaded }

class NotificationsState extends Equatable {
  final NotificationsStatus status;
  final List<AppNotification> notifications;

  const NotificationsState({
    this.status = NotificationsStatus.initial,
    this.notifications = const [],
  });

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  NotificationsState copyWith({
    NotificationsStatus? status,
    List<AppNotification>? notifications,
  }) {
    return NotificationsState(
      status: status ?? this.status,
      notifications: notifications ?? this.notifications,
    );
  }

  @override
  List<Object?> get props => [status, notifications];
}
