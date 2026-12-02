import 'dart:async';
import 'dart:convert';
import "dart:developer";
import 'dart:io';
import "package:firebase_core/firebase_core.dart";
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/network/log_interceptor.dart';
import 'package:k_code/src/core/shared/shared/cubits/notifications_count_cubit/notifications_count_cubit.dart';

part 'navigation_types.dart';
part 'notification_routes.dart';

Future<void> backgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  log('========= >>> backGroundMessage ${message.data}');
}

class NotificationService {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    importance: Importance.high,
  );

  Future<bool> _requestPermissions() async {
    bool? result;
    if (Platform.isIOS) {
      result = await _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
    }
    await _createAndroidChannel();
    return result ?? false;
  }

  Future<void> _createAndroidChannel() async {
    _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_channel);
  }

  void _showNotification(RemoteMessage message) async {
    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
        DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        );
    AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: 'Flutter App',
          enableVibration: true,
          playSound: true,
          icon: "@mipmap/ic_launcher",
          importance: Importance.high,
          priority: Priority.max,
        );
    final notificationDetails = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );
    final notification = message.notification;
    await _flutterLocalNotificationsPlugin.show(
      notification.hashCode,
      notification?.title ?? '',
      notification?.body,
      notificationDetails,
      payload: json.encode(message.toMap()),
    );
  }

  Future<void> _initLocalNotification() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings("@mipmap/ic_launcher");

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse? payload) {
        if (payload?.payload != null) {
          _handleNotificationsTap(
            RemoteMessage.fromMap(json.decode(payload?.payload ?? "")),
          );
        }
      },
    );

    // Check if app was opened from a terminated state by tapping a local notification
    final NotificationAppLaunchDetails? notificationAppLaunchDetails =
        await _flutterLocalNotificationsPlugin
            .getNotificationAppLaunchDetails();

    if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
      final String? payload =
          notificationAppLaunchDetails?.notificationResponse?.payload;
      if (payload != null && payload.isNotEmpty) {
        try {
          final RemoteMessage message = RemoteMessage.fromMap(
            json.decode(payload),
          );
          _handleNotificationsTap(message);
        } catch (e) {
          log('Error parsing notification payload: $e');
        }
      }
    }
  }

  Future<void> _registerNotification() async {
    FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
    await firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  void _handleNotificationsTap(RemoteMessage? message) async {
    if (message == null) return;
    NotificationNavigator._instance?.onRoutingMessage(message);
  }

  Future<String> getFcmToken() async {
    String? token;
    if (Platform.isIOS) {
      print('IOS');
      token = await FirebaseMessaging.instance.getAPNSToken();
    } else {
      print('ANDROID');
      token = await FirebaseMessaging.instance.getToken();
    }
    log("Firebase Fcm token : ${token.toString()}");
    return token ?? "";
  }

  Future<void> _setForegroundNotificationOptions() async {
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> setupNotifications() async {
    await _registerNotification();
    await _requestPermissions();
    await _setForegroundNotificationOptions();
    await getFcmToken();
    await _initLocalNotification();

    if (NotificationNavigator._instance != null) {
      await NotificationNavigator._instance!.init();
    }

    _configureNotification();
  }

  void _configureNotification() async {
    FirebaseMessaging.onBackgroundMessage(backgroundHandler);
    FirebaseMessaging.onMessage.listen((RemoteMessage event) {
      Go.navigatorKey.currentContext!
          .read<NotificationsCountCubit>()
          .changeStatusNotify(true);
      _showNotification(event);
    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage event) {
      Go.navigatorKey.currentContext!
          .read<NotificationsCountCubit>()
          .changeStatusNotify(true);
      _handleNotificationsTap(event);
    });
  }
}

class NotificationNavigator {
  NotificationNavigator._({
    required this.onRoutingMessage,
    required this.onNoInitialMessage,
  });

  static NotificationNavigator? _instance;
  RemoteMessage? _message;

  factory NotificationNavigator({
    required void Function(RemoteMessage message) onRoutingMessage,
    required void Function() onNoInitialMessage,
  }) {
    return _instance ??= NotificationNavigator._(
      onRoutingMessage: onRoutingMessage,
      onNoInitialMessage: onNoInitialMessage,
    );
  }

  Future<void> init() async {
    _message = await FirebaseMessaging.instance.getInitialMessage();
    if (_message != null) {
      onRoutingMessage(_message!);
    } else {
      onNoInitialMessage();
    }
  }

  final void Function(RemoteMessage message) onRoutingMessage;
  final void Function() onNoInitialMessage;
}
