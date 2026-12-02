part of 'notifications_count_cubit.dart';

final class NotificationsCountState {
  final bool isShowNotify;

  const NotificationsCountState({this.isShowNotify = false});

  factory NotificationsCountState.initial() {
    return const NotificationsCountState(isShowNotify: false);
  }

  NotificationsCountState copyWith({bool? isShowNotify}) {
    return NotificationsCountState(
      isShowNotify: isShowNotify ?? this.isShowNotify,
    );
  }
}
