import 'package:equatable/equatable.dart';

enum NotificationType { geofence, budget }

class AppNotification extends Equatable {
  final String id;
  final NotificationType type;
  final String title;
  final String message;
  final String timeLabel;
  final bool isRead;

  /// Store the alert is about (used to prefill the cash-spending sheet).
  final String storeName;

  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.timeLabel,
    required this.isRead,
    this.storeName = '',
  });

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      type: type,
      title: title,
      message: message,
      timeLabel: timeLabel,
      isRead: isRead ?? this.isRead,
      storeName: storeName,
    );
  }

  @override
  List<Object?> get props => [id, type, title, message, timeLabel, isRead, storeName];
}
