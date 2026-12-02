part of 'notification_service.dart';

enum NotificationType {
  testFcm('test', navigation: NotificationsNavigation()),
  fundCreated('fund_created', navigation: CongratulationsNavigation()),
  referralEarned('referral_earned', navigation: ReferFriendsNavigation()),
  firstFundBonus('first_fund_bonus', navigation: NotificationsNavigation());

  final String type;
  final NotificationNavigation navigation;

  const NotificationType(this.type, {required this.navigation});
}
