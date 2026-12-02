part of 'notification_service.dart';

class NotificationRoutes {
  static void navigateByType(Map<String, dynamic> data) {
    logDebug("FCM Data: $data");
    final String type = data['type'].toString();
    final notifcationType = type.type;
    notifcationType.navigation.navigate(data: data);
  }
}

extension GetNotificationTypeById on String {
  NotificationType get type {
    return NotificationType.values.firstWhere((element) => element.type == this);
  }
}

abstract interface class NotificationNavigation {
  void navigate({required Map<String, dynamic> data});
}

class NotificationsNavigation implements NotificationNavigation {
  const NotificationsNavigation();
  @override
  void navigate({required Map<String, dynamic> data}) {
    print('Navigate to notifications screen with logic: $data');
  }
}

class CongratulationsNavigation implements NotificationNavigation {
  const CongratulationsNavigation();
  @override
  void navigate({required Map<String, dynamic> data}) {
    print('Navigate to Congratulations screen with logic: $data');
  }
}

class ReferFriendsNavigation implements NotificationNavigation {
  const ReferFriendsNavigation();
  @override
  void navigate({required Map<String, dynamic> data}) {
    print('Navigate to ReferFriends screen with logic: $data');
  }
}
