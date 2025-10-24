import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin plugin = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iOSSettings = DarwinInitializationSettings(
      requestSoundPermission: true,
      requestAlertPermission: true,
      requestBadgePermission: true,
    );

    await plugin.initialize(
      const InitializationSettings(android: androidSettings, iOS: iOSSettings),
    );
  }

  Future<void> requestPermissions() async {
    await plugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  Future<void> requestAndroidPermissions() async {
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }
  }

  // 📅 Agenda notificação diária
  Future<void> scheduleDailyNotification({
    required int id,
    required String title,
    required String body,
    required TimeOfDay time,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'med_channel',
      'Lembretes',
      channelDescription: 'Lembretes diários de medicação',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      //sound: RawResourceAndroidNotificationSound('med_reminder'),
    );

    final iosDetails = DarwinNotificationDetails(
      sound: 'med_reminder.aiff',
    );

    final tzDateTime = _nextInstanceOfTime(time);

    await plugin.zonedSchedule(
      id,
      title,
      body,
      tzDateTime,
      NotificationDetails(android: androidDetails, iOS: iosDetails),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      // uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime, // Removido
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  // 🔔 Dispara notificação imediata
  Future<void> showInstantNotification({
    required int id,
    required String title,
    required String body,
    bool withSound = true,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'instant_channel',
      'Notificações Instantâneas',
      channelDescription: 'Canal para testes imediatos',
      importance: Importance.max,
      priority: Priority.high,
      playSound: withSound,
      //sound: withSound ? RawResourceAndroidNotificationSound('med_reminder'): null,
    );

    final iosDetails = DarwinNotificationDetails(
      sound: withSound ? 'med_reminder.aiff' : null,
    );

    await plugin.show(
      id,
      title,
      body,
      NotificationDetails(android: androidDetails, iOS: iosDetails),
    );
  }

  // ⏱ Teste rápido de notificação (1 minuto à frente) - Mantido para referência
  Future<void> scheduleTestNotification() async {
    final now = tz.TZDateTime.now(tz.local);
    final tzDateTime = now.add(const Duration(minutes: 1));

    await plugin.zonedSchedule(
      12345,
      'Teste Agendado',
      'Isso deve disparar!',
      tzDateTime,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'test_channel',
          'Canal de Teste',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      // uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime, // Removido
    );
  }

  // ⚡ Calcula próxima instância do horário para agendamento diário
  tz.TZDateTime _nextInstanceOfTime(TimeOfDay tod) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      tod.hour,
      tod.minute,
      0, // Segundos
      0, // Milissegundos
    );

    // Se o horário agendado para hoje já passou, agende para amanhã
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  Future<void> cancel(int id) async => plugin.cancel(id);
}
