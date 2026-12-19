import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as timezone_data;
import 'package:timezone/timezone.dart' as timezone;

class DailyReminderService {
  DailyReminderService._();

  static final DailyReminderService instance = DailyReminderService._();

  static const int _notificationId = 555;
  static const String _addTransactionPayload = 'add_transaction';

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  VoidCallback? _openAddTransaction;
  bool _pendingOpenAddTransaction = false;

  Future<void> initialize() async {
    // Load the time zone database and set the phone's local time zone.
    timezone_data.initializeTimeZones();

    final localTimeZone = await FlutterTimezone.getLocalTimezone();
    timezone.setLocalLocation(
      timezone.getLocation(localTimeZone.identifier),
    );

    // Do not ask for permission during startup.
    // Permission is requested only when the user turns the reminder on.
    await _notifications.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: _handleNotificationTap,
    );
  }

  Future<void> checkIfAppWasOpenedFromNotification() async {
    final launchDetails = await _notifications
        .getNotificationAppLaunchDetails();

    if (launchDetails?.didNotificationLaunchApp ?? false) {
      _pendingOpenAddTransaction = true;
    }
  }

  Future<bool> requestPermission() async {
    if (Platform.isAndroid) {
      final granted = await _notifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();

      // Older Android versions may not need to show a permission prompt.
      return granted ?? true;
    }

    if (Platform.isIOS) {
      final granted = await _notifications
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(
            alert: true,
            badge: false,
            sound: false,
          );

      return granted ?? false;
    }

    return false;
  }

  Future<void> scheduleDailyReminder({
    required int hour,
    required int minute,
  }) async {
    final now = timezone.TZDateTime.now(timezone.local);

    var nextReminder = timezone.TZDateTime(
      timezone.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    // If today's chosen time has passed, begin tomorrow.
    if (!nextReminder.isAfter(now)) {
      nextReminder = nextReminder.add(const Duration(days: 1));
    }

    await _notifications.zonedSchedule(
      id: _notificationId,
      title: 'Buku555 reminder',
      body: 'Take a moment to log today’s transactions.',
      scheduledDate: nextReminder,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_transaction_reminder',
          'Daily transaction reminder',
          channelDescription: 'A daily reminder to log transactions.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      // Inexact scheduling avoids requesting Android's exact-alarm access.
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: _addTransactionPayload,
    );
  }

  Future<void> cancelDailyReminder() async {
    await _notifications.cancel(id: _notificationId);
  }

  void _handleNotificationTap(NotificationResponse response) {
    if (response.payload != _addTransactionPayload) return;
    _openAddTransactionPage();
  }

  void registerAddTransactionHandler(VoidCallback handler) {
    _openAddTransaction = handler;

    if (_pendingOpenAddTransaction) {
      _pendingOpenAddTransaction = false;
      handler();
    }
  }

  void unregisterAddTransactionHandler() {
    _openAddTransaction = null;
  }

  void _openAddTransactionPage() {
    final handler = _openAddTransaction;

    if (handler == null) {
      // Keep the request until NavigationScreen is available.
      _pendingOpenAddTransaction = true;
      return;
    }

    handler();
  }
}
