import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'home_page.dart';
import 'theme_provider.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  final InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );
  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Egg Timer',
            themeMode: theme.mode,
            theme: ThemeData(
              brightness: Brightness.light,
              primarySwatch: Colors.amber,
              scaffoldBackgroundColor: const Color(0xFFFFFBF5),
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                elevation: 0,
                centerTitle: true,
              ),
              fontFamily: 'Nunito',

              textTheme: const TextTheme(
                headlineLarge: TextStyle(
                  fontFamily: 'Schoolbell',
                  fontSize: 32,
                ),
                headlineMedium: TextStyle(
                  fontFamily: 'Schoolbell',
                  fontSize: 28,
                ),
                headlineSmall: TextStyle(
                  fontFamily: 'Schoolbell',
                  fontSize: 24,
                ),

                titleLarge: TextStyle(fontFamily: 'Schoolbell', fontSize: 45),
                titleMedium: TextStyle(fontFamily: 'Schoolbell', fontSize: 20),
                titleSmall: TextStyle(fontFamily: 'Schoolbell', fontSize: 18),

                bodyLarge: TextStyle(fontFamily: 'Nunito', fontSize: 16),
                bodyMedium: TextStyle(fontFamily: 'Nunito', fontSize: 14),
                bodySmall: TextStyle(fontFamily: 'Nunito', fontSize: 12),
              ),
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              scaffoldBackgroundColor: const Color(0xFF0F1724),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF0F1724),
                foregroundColor: Colors.white,
                centerTitle: true,
                titleTextStyle: TextStyle(
                  fontFamily: 'Schoolbell',
                  fontSize: 52,
                  color: Colors.white,
                ),
              ),
              fontFamily: 'Nunito',
            ),
            home: const HomePage(),
          );
        },
      ),
    );
  }
}
