part of 'notifications_bloc.dart';

sealed class NotificationsEvent {
  final AuthorizationStatus status;

  const NotificationsEvent(this.status);
}

class NotificationStatusChange extends NotificationsEvent {
  NotificationStatusChange(super.status);
}
