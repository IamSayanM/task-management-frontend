import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_application/dashboard.dart';
import 'package:task_manager_application/provider/auth_provider.dart';
import 'package:task_manager_application/provider/task_provider.dart';
import 'package:task_manager_application/theme/app_theme.dart';
import 'package:task_manager_application/view/auth_pages/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()), // 🔥 ADD THIS
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Task Manager',
        initialRoute: '/login',
        routes: {
          '/login': (context) => const Login(),
          '/dashboard': (context) => const Dashboard(),
        },
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
      ),
    );
  }
}
