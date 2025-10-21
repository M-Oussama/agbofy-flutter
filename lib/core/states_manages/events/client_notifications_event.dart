abstract class NotificationsEvent {}

class FetchClientNotificationEvent extends NotificationsEvent{
  final String? filter;

  FetchClientNotificationEvent({ this.filter});
} 