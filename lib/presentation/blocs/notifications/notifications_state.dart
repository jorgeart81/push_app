part of 'notifications_bloc.dart';

sealed class NotificationsState extends Equatable {
  final AuthorizationStatus status;
  final List<dynamic> notifications;

  const NotificationsState({required this.status, required this.notifications});

  copyWith({AuthorizationStatus? status, List<dynamic>? notifications});

  @override
  List<Object> get props => [status, notifications];
}

final class NotificationsInitial extends NotificationsState {
  const NotificationsInitial({
    super.status = AuthorizationStatus.notDetermined,
    super.notifications = const [],
  });

  @override
  copyWith({AuthorizationStatus? status, List? notifications}) =>
      NotificationsInitial(
        status: status ?? this.status,
        notifications: notifications ?? this.notifications,
      );
}
