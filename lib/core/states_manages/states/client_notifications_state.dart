
import '../../../models/clientNotification.dart';

abstract class NotificationsState {}

class NotificationsLoading extends NotificationsState {}

class NotificationsInitial extends NotificationsState {}

class NotificationsError extends NotificationsState {
  final String message;

  NotificationsError({required this.message});
}

class NotificationsLoaded extends NotificationsState { 
  // final List<ClientNotifications> data;
  final ClientNotifications data;
  
  NotificationsLoaded({required this.data});
}