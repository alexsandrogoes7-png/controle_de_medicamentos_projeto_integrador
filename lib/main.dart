import 'package:flutter/material.dart';
import 'services/notification_service.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa os dados de fuso horário
  tz_data.initializeTimeZones();

  // Pega o fuso horário local (agora retorna apenas uma String)
  final String timeZoneName = await FlutterTimezone.getLocalTimezone();
  tz.setLocalLocation(tz.getLocation(timeZoneName));

  // Inicializa serviço de notificações
  final notif = NotificationService();
  await notif.init();

  // Pede permissão no iOS
  await notif.requestPermissions();

  // Pede permissão no Android (Android 13+)
  await notif.requestAndroidPermissions();

  runApp(const ControleMedicamentosApp());
}

class ControleMedicamentosApp extends StatelessWidget {
  const ControleMedicamentosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Controle de Medicamentos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
